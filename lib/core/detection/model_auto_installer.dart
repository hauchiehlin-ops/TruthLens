import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

import '../services/preferences_service.dart';
import 'device_capabilities.dart';
import 'model_catalog.dart';
import 'model_catalog_service.dart';
import 'model_manager.dart';

/// 目前的網路類型。只分「可放心下載大檔」與「行動網路」兩類。
enum NetworkKind { unmetered, cellular, none }

/// 可注入的網路偵測，方便測試。
abstract class NetworkProbe {
  Future<NetworkKind> current();

  /// 網路狀態改變時發出；用來在連上 Wi‑Fi 後自動續傳。
  Stream<NetworkKind> get changes;
}

class ConnectivityNetworkProbe implements NetworkProbe {
  final Connectivity _connectivity;
  ConnectivityNetworkProbe([Connectivity? connectivity])
    : _connectivity = connectivity ?? Connectivity();

  static NetworkKind _classify(List<ConnectivityResult> results) {
    if (results.any(
      (r) =>
          r == ConnectivityResult.wifi ||
          r == ConnectivityResult.ethernet ||
          r == ConnectivityResult.vpn ||
          r == ConnectivityResult.other,
    )) {
      return NetworkKind.unmetered;
    }
    if (results.contains(ConnectivityResult.mobile)) return NetworkKind.cellular;
    return NetworkKind.none;
  }

  @override
  Future<NetworkKind> current() async {
    try {
      return _classify(await _connectivity.checkConnectivity());
    } catch (_) {
      // 偵測失敗（例如桌面平台沒有實作）時當作可下載，交給下載本身處理錯誤。
      return NetworkKind.unmetered;
    }
  }

  @override
  Stream<NetworkKind> get changes =>
      _connectivity.onConnectivityChanged.map(_classify);
}

/// 一顆待安裝或待更新的模型。
class PendingModel {
  final String role;
  final ModelVariant variant;
  final bool isUpdate;
  const PendingModel(this.role, this.variant, {this.isUpdate = false});
}

/// 自動安裝與更新模型，使用者不必挑選。
///
/// - catalog 標為 [InstallPolicy.auto] 的必要模型：只要裝置記憶體足夠就自動下載。
/// - 已安裝的任何模型：catalog 換了檔案（sha256 不同）就在背景更新。下載先寫到
///   暫存檔，驗證通過才替換，失敗時舊版照常可用。
/// - [InstallPolicy.optional] 的增強模型（容量大、效能較佳）只透過
///   [optionalOffers] 詢問使用者一次。
/// - 行動網路下，必要模型要等使用者同意一次（[needsCellularConsent]）才下載；
///   否則等連上 Wi‑Fi 再自動進行。
///
/// 分析不必等下載完成：未裝好的引擎會被略過，權重自動分給其他引擎。
class ModelAutoInstaller extends ChangeNotifier {
  final ModelManager modelManager;
  final ModelCatalogService catalogService;
  final PreferencesService prefs;
  final NetworkProbe network;
  final Future<DeviceCapabilities> Function() _detectDevice;

  ModelAutoInstaller({
    required this.modelManager,
    required this.catalogService,
    required this.prefs,
    NetworkProbe? network,
    Future<DeviceCapabilities> Function()? detectDevice,
  }) : network = network ?? ConnectivityNetworkProbe(),
       _detectDevice = detectDevice ?? DeviceCapabilities.detect;

  ModelCatalog? _catalog;
  DeviceCapabilities? _device;
  List<PendingModel> _pending = const [];
  PendingModel? _current;
  int _completed = 0;
  int _total = 0;
  bool _running = false;
  bool _needsCellularConsent = false;
  StreamSubscription<NetworkKind>? _networkSub;
  final List<PendingModel> _queuedOptional = [];

  /// 正在下載的模型；沒有在下載時為 null。
  PendingModel? get current => _current;
  bool get isRunning => _running;
  int get completed => _completed;
  int get total => _total;

  /// 尚未完成的必要模型與更新。
  List<PendingModel> get pending => List.unmodifiable(_pending);

  /// 合計還要下載的位元組。
  int get pendingBytes =>
      _pending.fold(0, (sum, m) => sum + m.variant.sizeBytes);

  /// 在行動網路下有必要模型待下載，且使用者還沒表態。UI 應詢問一次。
  bool get needsCellularConsent => _needsCellularConsent;

  /// 啟動時呼叫：比對 catalog 與已安裝狀態，自動下載缺少的必要模型與更新。
  /// 可重複呼叫；執行中時直接返回。
  Future<void> start() async {
    if (_running) return;
    _catalog = await catalogService.load();
    _device ??= await _detectDevice();
    await modelManager.refreshInstallStates();
    _pending = _computePending();
    notifyListeners();
    await _runIfAllowed();
  }

  /// 使用者回答行動網路下是否下載。
  Future<void> setCellularConsent(bool allow) async {
    _needsCellularConsent = false;
    await prefs.setCellularModelDownloadAllowed(allow);
    notifyListeners();
    await _runIfAllowed();
  }

  /// 可以詢問使用者的增強模型：選用、未安裝、未婉拒、裝置跑得動，
  /// 且涵蓋這份文件的語言（或宣稱多語）。
  List<PendingModel> optionalOffers(String languageCode) {
    final catalog = _catalog;
    final device = _device;
    if (catalog == null || device == null) return const [];
    return [
      for (final model in catalog.models)
        for (final v in model.variants)
          if (v.installPolicy == InstallPolicy.optional &&
              v.isDownloadable &&
              v.minRamMb <= device.totalRamMb &&
              !modelManager.isVariantInstalled(model.role, v.id) &&
              !prefs.declinedOptionalModels.contains(v.id) &&
              !_queuedOptional.any((q) => q.variant.id == v.id) &&
              (v.languages.contains(languageCode) ||
                  v.languages.contains('multi')))
            PendingModel(model.role, v),
    ];
  }

  /// 使用者同意下載增強模型：排進佇列，在背景下載，不擋分析。
  Future<void> installOptional(PendingModel model) async {
    _queuedOptional.add(model);
    _pending = [..._pending, model];
    notifyListeners();
    await _run();
  }

  Future<void> declineOptional(PendingModel model) =>
      prefs.declineOptionalModel(model.variant.id);

  List<PendingModel> _computePending() {
    final catalog = _catalog!;
    final device = _device!;
    final result = <PendingModel>[];
    for (final model in catalog.models) {
      for (final v in model.variants) {
        if (!v.isDownloadable) continue;
        final installed = modelManager.isVariantInstalled(model.role, v.id);
        if (installed) {
          // 已安裝的模型（含使用者先前選裝的增強模型）一律自動更新
          if (modelManager.hasUpdate(model.role, v)) {
            result.add(PendingModel(model.role, v, isUpdate: true));
          }
          continue;
        }
        if (v.installPolicy != InstallPolicy.auto) continue;
        if (v.minRamMb > device.totalRamMb) continue;
        result.add(PendingModel(model.role, v));
      }
    }
    for (final q in _queuedOptional) {
      if (!modelManager.isVariantInstalled(q.role, q.variant.id) &&
          !result.any((r) => r.variant.id == q.variant.id)) {
        result.add(q);
      }
    }
    return result;
  }

  Future<void> _runIfAllowed() async {
    if (_pending.isEmpty) return;
    final kind = await network.current();
    switch (kind) {
      case NetworkKind.unmetered:
        await _run();
      case NetworkKind.cellular:
        final allowed = prefs.cellularModelDownloadAllowed;
        if (allowed == true) {
          await _run();
        } else {
          if (allowed == null && !_needsCellularConsent) {
            _needsCellularConsent = true;
            notifyListeners();
          }
          _waitForBetterNetwork();
        }
      case NetworkKind.none:
        _waitForBetterNetwork();
    }
  }

  void _waitForBetterNetwork() {
    _networkSub ??= network.changes.listen((kind) {
      if (kind == NetworkKind.unmetered ||
          (kind == NetworkKind.cellular &&
              prefs.cellularModelDownloadAllowed == true)) {
        _networkSub?.cancel();
        _networkSub = null;
        unawaited(_run());
      }
    });
  }

  Future<void> _run() async {
    if (_running || _pending.isEmpty) return;
    _running = true;
    _completed = 0;
    _total = _pending.length;
    notifyListeners();
    try {
      // 逐顆依序下載：並行會互搶頻寬，同一角色也只能同時下載一顆。
      while (_pending.isNotEmpty) {
        final next = _pending.first;
        _current = next;
        notifyListeners();
        await modelManager.downloadVariant(next.role, next.variant);
        // 失敗不重試到底：留到下次啟動或網路恢復時再試，不阻塞其餘模型。
        _pending = _pending.sublist(1);
        _queuedOptional.removeWhere((q) => q.variant.id == next.variant.id);
        _completed++;
        notifyListeners();
      }
    } finally {
      _current = null;
      _running = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _networkSub?.cancel();
    super.dispose();
  }
}
