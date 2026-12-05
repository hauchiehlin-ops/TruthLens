import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 收費設定集中於此。正式 Bundle ID 定案後只需改 [proProductId]，
/// 並同步修改 `storekit/OmniTracePro.storekit` 與 App Store Connect 的產品。
class StoreConfig {
  const StoreConfig._();

  /// 專業版（非消耗型、一次性買斷）。
  static const proProductId = 'com.omnitrace.omnitrace.pro';

  /// 首次取得 App 起算的全功能試用天數。
  static const trialDays = 7;
}

/// 試用／購買狀態。
enum EntitlementStatus {
  /// 非 Apple 平台：不收費，全部功能開放，也不顯示任何付費 UI。
  free,

  /// 已購買專業版。
  pro,

  /// 試用期內。
  trial,

  /// 試用已結束且未購買：分析功能鎖定。
  expired,
}

enum PurchaseOutcome { purchased, pending, cancelled, failed }

/// 專業版商品資訊（價格一律用 StoreKit 回傳的在地化字串，不自行換算）。
class StoreProduct {
  final String id;
  final String displayName;
  final String description;
  final String displayPrice;

  const StoreProduct({
    required this.id,
    required this.displayName,
    required this.description,
    required this.displayPrice,
  });
}

/// StoreKit 原生層的抽象，方便測試替換。
abstract class StoreBackend {
  /// 首次取得 App 的時間（AppTransaction.originalPurchaseDate）；
  /// 無法取得或驗證失敗時回傳 null。
  Future<DateTime?> originalPurchaseDate();
  Future<List<StoreProduct>> products(List<String> ids);
  Future<PurchaseOutcome> purchase(String id);
  Future<Set<String>> entitlements();
  Future<Set<String>> restore();

  /// 原生端主動通知（Ask to Buy 核准、其他裝置購買、退款撤銷）。
  set onEntitlementsChanged(void Function(Set<String> ids)? callback);
}

/// StoreKit 2 經 `com.omnitrace/store` MethodChannel（見 ios|macos/Runner/StorePlugin.swift）。
class MethodChannelStoreBackend implements StoreBackend {
  static const _channel = MethodChannel('com.omnitrace/store');

  void Function(Set<String> ids)? _onChanged;

  MethodChannelStoreBackend() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'entitlementsChanged') {
        _onChanged?.call(_ids(call.arguments));
      }
      return null;
    });
  }

  @override
  set onEntitlementsChanged(void Function(Set<String> ids)? callback) =>
      _onChanged = callback;

  static Set<String> _ids(Object? raw) =>
      raw is List ? raw.whereType<String>().toSet() : <String>{};

  @override
  Future<DateTime?> originalPurchaseDate() async {
    final raw = await _channel.invokeMapMethod<String, Object?>(
      'appTransaction',
    );
    final ms = raw?['originalPurchaseDateMs'];
    return ms is int ? DateTime.fromMillisecondsSinceEpoch(ms) : null;
  }

  @override
  Future<List<StoreProduct>> products(List<String> ids) async {
    final raw =
        await _channel.invokeListMethod<Object?>('products', {'ids': ids}) ??
        const [];
    return [
      for (final item in raw.whereType<Map>())
        StoreProduct(
          id: '${item['id']}',
          displayName: '${item['displayName'] ?? ''}',
          description: '${item['description'] ?? ''}',
          displayPrice: '${item['displayPrice'] ?? ''}',
        ),
    ];
  }

  @override
  Future<PurchaseOutcome> purchase(String id) async {
    final raw = await _channel.invokeMethod<String>('purchase', {'id': id});
    return switch (raw) {
      'purchased' => PurchaseOutcome.purchased,
      'pending' => PurchaseOutcome.pending,
      _ => PurchaseOutcome.cancelled,
    };
  }

  @override
  Future<Set<String>> entitlements() async =>
      _ids(await _channel.invokeMethod<Object?>('entitlements'));

  @override
  Future<Set<String>> restore() async =>
      _ids(await _channel.invokeMethod<Object?>('restore'));
}

/// 試用與專業版權益。
///
/// 試用起算日取下列「最早」者，並寫回本機，只會往前不會往後：
/// 1. StoreKit 2 `AppTransaction.originalPurchaseDate`——使用者以該 Apple ID
///    首次取得 App 的時間，由 Apple 簽章，刪除重裝、換裝置都不會變。
/// 2. 本機首次啟動時間（SharedPreferences）——離線或 AppTransaction 失敗時的後備。
///
/// 另記錄「看過的最晚時間」，把系統時鐘往回調不會延長試用。
/// 限制：換一個 Apple ID 重新下載會得到新的 originalPurchaseDate（等同新使用者，
/// 這是 Apple 的設計）；首次啟動就離線又刪除重裝，可重置本機後備值，直到下次連線
/// 取得 AppTransaction 為止。
class EntitlementService extends ChangeNotifier {
  static const _kTrialStartMs = 'entitlement_trial_start_ms';
  static const _kLastSeenMs = 'entitlement_last_seen_ms';
  static const _kProCached = 'entitlement_pro_cached';

  final bool isApplePlatform;

  /// 建構時未注入時，第一次用到才建立 MethodChannel 後端（非 Apple 平台永遠不建立）。
  StoreBackend? _backend;
  final DateTime Function() _clock;

  SharedPreferences? _prefs;
  DateTime? _trialStart;
  DateTime? _lastSeen;
  bool _isPro = false;
  bool _storeChecked = false;
  StoreProduct? _product;
  bool _busy = false;

  EntitlementService({
    bool? isApplePlatform,
    StoreBackend? storeBackend,
    DateTime Function()? clock,
  }) : _backend = storeBackend,
       isApplePlatform = isApplePlatform ?? _detectApplePlatform(),
       _clock = clock ?? DateTime.now;

  static bool _detectApplePlatform() =>
      !kIsWeb && (Platform.isIOS || Platform.isMacOS);

  StoreBackend? get _store =>
      isApplePlatform ? (_backend ??= MethodChannelStoreBackend()) : null;

  bool get isPro => _isPro;
  bool get busy => _busy;
  StoreProduct? get product => _product;
  DateTime? get trialStart => _trialStart;

  /// 是否需要顯示任何付費 UI（只有 Apple 平台）。
  bool get paywallEnabled => isApplePlatform;

  DateTime get _now {
    final now = _clock();
    final last = _lastSeen;
    return last != null && now.isBefore(last) ? last : now;
  }

  DateTime? get trialEnd =>
      _trialStart?.add(const Duration(days: StoreConfig.trialDays));

  /// 試用剩餘天數（無條件進位；試用結束為 0）。
  int get trialDaysLeft {
    final end = trialEnd;
    if (end == null) return StoreConfig.trialDays;
    final left = end.difference(_now);
    if (left <= Duration.zero) return 0;
    return (left.inMinutes / Duration.minutesPerDay).ceil();
  }

  EntitlementStatus get status {
    if (!isApplePlatform) return EntitlementStatus.free;
    if (_isPro) return EntitlementStatus.pro;
    return trialDaysLeft > 0
        ? EntitlementStatus.trial
        : EntitlementStatus.expired;
  }

  /// 能否使用 App。試用結束且未購買時鎖定全部功能（含歷史紀錄與報告），
  /// 由路由一律導向付費牆；只留隱私權政策與說明頁可讀。
  bool get canAnalyze => status != EntitlementStatus.expired;

  /// 啟動時呼叫：只讀本機狀態（快速），StoreKit 查詢在背景進行。
  Future<void> load() async {
    if (!isApplePlatform) return;
    _prefs = await SharedPreferences.getInstance();
    final now = _clock();
    final storedStart = _prefs!.getInt(_kTrialStartMs);
    final storedSeen = _prefs!.getInt(_kLastSeenMs);
    _trialStart = storedStart != null
        ? DateTime.fromMillisecondsSinceEpoch(storedStart)
        : now;
    _lastSeen = storedSeen != null
        ? DateTime.fromMillisecondsSinceEpoch(storedSeen)
        : null;
    _isPro = _prefs!.getBool(_kProCached) ?? false;
    await _persist();
    _scheduleExpiry();
    unawaited(refreshFromStore());
  }

  Timer? _expiryTimer;

  /// 使用中剛好到期時通知監聽者（路由會立即導向付費牆），不必等下次啟動。
  void _scheduleExpiry() {
    _expiryTimer?.cancel();
    final end = trialEnd;
    if (end == null || _isPro) return;
    final wait = end.difference(_clock());
    if (wait <= Duration.zero) return;
    _expiryTimer = Timer(wait + const Duration(seconds: 1), notifyListeners);
  }

  @override
  void dispose() {
    _expiryTimer?.cancel();
    super.dispose();
  }

  /// 向 StoreKit 取得首次取得日期、目前權益與商品價格。失敗時保留本機狀態。
  Future<void> refreshFromStore() async {
    final store = _store;
    if (store == null) return;
    store.onEntitlementsChanged = _applyEntitlements;
    await Future.wait([
      _guard(() async {
        final original = await store.originalPurchaseDate();
        if (original != null &&
            (_trialStart == null || original.isBefore(_trialStart!))) {
          _trialStart = original;
        }
      }),
      _guard(() async => _applyEntitlements(await store.entitlements())),
      _guard(() async {
        final list = await store.products([StoreConfig.proProductId]);
        _product = list
            .where((p) => p.id == StoreConfig.proProductId)
            .firstOrNull;
      }),
    ]);
    _storeChecked = true;
    await _persist();
    _scheduleExpiry();
    notifyListeners();
  }

  /// StoreKit 是否已回應過（用於判斷價格／按鈕是否可用）。
  bool get storeChecked => _storeChecked;

  Future<PurchaseOutcome> purchasePro() async {
    final store = _store;
    if (store == null || _busy) return PurchaseOutcome.failed;
    _setBusy(true);
    try {
      final outcome = await store.purchase(StoreConfig.proProductId);
      if (outcome == PurchaseOutcome.purchased) {
        _applyEntitlements({..._entitledIds(), StoreConfig.proProductId});
      }
      return outcome;
    } catch (e) {
      debugPrint('[Entitlement] purchase failed: $e');
      return PurchaseOutcome.failed;
    } finally {
      _setBusy(false);
    }
  }

  /// 恢復購買（App Store 審核準則 3.1.1）。回傳恢復後是否為專業版；
  /// 連線／登入失敗時拋出例外，由 UI 顯示錯誤。
  Future<bool> restorePurchases() async {
    final store = _store;
    if (store == null) return false;
    _setBusy(true);
    try {
      _applyEntitlements(await store.restore());
      return _isPro;
    } finally {
      _setBusy(false);
    }
  }

  Set<String> _entitledIds() => _isPro ? {StoreConfig.proProductId} : {};

  void _applyEntitlements(Set<String> ids) {
    final pro = ids.contains(StoreConfig.proProductId);
    if (pro == _isPro) return;
    _isPro = pro;
    unawaited(_persist());
    notifyListeners();
  }

  void _setBusy(bool value) {
    _busy = value;
    notifyListeners();
  }

  Future<void> _guard(Future<void> Function() body) async {
    try {
      await body().timeout(const Duration(seconds: 15));
    } catch (e) {
      debugPrint('[Entitlement] StoreKit query failed: $e');
    }
  }

  Future<void> _persist() async {
    final prefs = _prefs;
    if (prefs == null) return;
    final now = _now;
    _lastSeen = now;
    await Future.wait([
      if (_trialStart != null)
        prefs.setInt(_kTrialStartMs, _trialStart!.millisecondsSinceEpoch),
      prefs.setInt(_kLastSeenMs, now.millisecondsSinceEpoch),
      prefs.setBool(_kProCached, _isPro),
    ]);
  }
}
