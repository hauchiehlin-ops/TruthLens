import 'package:flutter_test/flutter_test.dart';
import 'package:omnitrace/app/router.dart' show paywallRedirect;
import 'package:omnitrace/core/services/entitlement_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeStore implements StoreBackend {
  DateTime? original;
  Set<String> owned = {};
  PurchaseOutcome nextOutcome = PurchaseOutcome.purchased;
  bool failQueries = false;
  void Function(Set<String>)? listener;

  @override
  set onEntitlementsChanged(void Function(Set<String> ids)? callback) =>
      listener = callback;

  @override
  Future<DateTime?> originalPurchaseDate() async {
    if (failQueries) throw Exception('offline');
    return original;
  }

  @override
  Future<Set<String>> entitlements() async {
    if (failQueries) throw Exception('offline');
    return owned;
  }

  @override
  Future<List<StoreProduct>> products(List<String> ids) async => [
    const StoreProduct(
      id: StoreConfig.proProductId,
      displayName: 'Pro',
      description: '',
      displayPrice: r'$9.99',
    ),
  ];

  @override
  Future<PurchaseOutcome> purchase(String id) async {
    if (nextOutcome == PurchaseOutcome.purchased) owned = {id};
    return nextOutcome;
  }

  @override
  Future<Set<String>> restore() async => owned;
}

void main() {
  final t0 = DateTime(2026, 12, 1, 9);
  late DateTime now;
  late _FakeStore store;

  EntitlementService build({bool apple = true}) => EntitlementService(
    isApplePlatform: apple,
    storeBackend: store,
    clock: () => now,
  );

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    now = t0;
    store = _FakeStore();
  });

  test('non-Apple platforms are free and never show a paywall', () async {
    final s = build(apple: false);
    await s.load();
    expect(s.status, EntitlementStatus.free);
    expect(s.canAnalyze, isTrue);
    expect(s.paywallEnabled, isFalse);
  });

  test('first launch starts a 7-day trial that then locks analysis', () async {
    var s = build();
    await s.load();
    await s.refreshFromStore();
    expect(s.status, EntitlementStatus.trial);
    expect(s.trialDaysLeft, 7);

    now = t0.add(const Duration(days: 6, hours: 1));
    s = build();
    await s.load();
    expect(s.trialDaysLeft, 1);
    expect(s.canAnalyze, isTrue);

    now = t0.add(const Duration(days: 7));
    s = build();
    await s.load();
    expect(s.status, EntitlementStatus.expired);
    expect(s.canAnalyze, isFalse);
  });

  test('AppTransaction date survives reinstall (local prefs wiped)', () async {
    store.original = t0.subtract(const Duration(days: 10));
    final s = build();
    await s.load(); // 本機看似首次啟動
    await s.refreshFromStore();
    expect(s.trialStart, store.original);
    expect(s.status, EntitlementStatus.expired);
  });

  test('a later AppTransaction date never extends the trial', () async {
    final s = build();
    await s.load();
    store.original = t0.add(const Duration(days: 3));
    await s.refreshFromStore();
    expect(s.trialStart, t0);
  });

  test('rolling the clock back does not extend the trial', () async {
    var s = build();
    await s.load();
    now = t0.add(const Duration(days: 8));
    s = build();
    await s.load();
    expect(s.status, EntitlementStatus.expired);

    now = t0.add(const Duration(days: 1)); // 使用者把系統時間調回去
    s = build();
    await s.load();
    expect(s.status, EntitlementStatus.expired);
  });

  test('purchase unlocks Pro and is cached for offline launches', () async {
    now = t0.add(const Duration(days: 30));
    store.original = t0;
    var s = build();
    await s.load();
    await s.refreshFromStore();
    expect(s.canAnalyze, isFalse);

    expect(await s.purchasePro(), PurchaseOutcome.purchased);
    expect(s.status, EntitlementStatus.pro);

    store.failQueries = true; // 離線
    s = build();
    await s.load();
    await s.refreshFromStore();
    expect(s.status, EntitlementStatus.pro);
  });

  test('restore and refunds follow StoreKit entitlements', () async {
    now = t0.add(const Duration(days: 30));
    store.original = t0;
    final s = build();
    await s.load();
    await s.refreshFromStore();
    expect(await s.restorePurchases(), isFalse);

    store.owned = {StoreConfig.proProductId};
    expect(await s.restorePurchases(), isTrue);
    expect(s.canAnalyze, isTrue);

    store.listener!({}); // 退款撤銷
    expect(s.status, EntitlementStatus.expired);
  });

  test('pending (Ask to Buy) does not unlock until approved', () async {
    now = t0.add(const Duration(days: 30));
    store.original = t0;
    final s = build();
    await s.load();
    await s.refreshFromStore();
    store.nextOutcome = PurchaseOutcome.pending;
    expect(await s.purchasePro(), PurchaseOutcome.pending);
    expect(s.isPro, isFalse);
    store.listener!({StoreConfig.proProductId});
    expect(s.isPro, isTrue);
  });

  test(
    'expired trial redirects every route except paywall/privacy/help',
    () async {
      store.original = t0;
      now = t0.add(const Duration(days: 30));
      final s = build();
      await s.load();
      await s.refreshFromStore();
      for (final route in [
        '/',
        '/history',
        '/report',
        '/settings',
        '/models',
      ]) {
        expect(paywallRedirect(s, route), '/pro', reason: route);
      }
      for (final route in ['/pro', '/privacy', '/help']) {
        expect(paywallRedirect(s, route), isNull, reason: route);
      }
      await s.purchasePro();
      expect(paywallRedirect(s, '/history'), isNull);
    },
  );

  test('trial, non-Apple and missing provider never redirect', () async {
    final trial = build();
    await trial.load();
    expect(paywallRedirect(trial, '/history'), isNull);
    final free = build(apple: false);
    await free.load();
    expect(paywallRedirect(free, '/'), isNull);
    expect(paywallRedirect(null, '/'), isNull);
  });
}
