import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:omnitrace/core/detection/device_capabilities.dart';
import 'package:omnitrace/core/detection/model_auto_installer.dart';
import 'package:omnitrace/core/detection/model_catalog_service.dart';
import 'package:omnitrace/core/detection/model_manager.dart';
import 'package:omnitrace/core/detection/model_provisioner.dart';
import 'package:omnitrace/core/services/preferences_service.dart';
import 'package:omnitrace/core/utils/app_version.dart';
import 'package:omnitrace/features/home/home_screen.dart';
import 'package:omnitrace/l10n/generated/app_localizations.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();

  // rootBundle 是全域的 CachingAssetBundle，快取的是 Future 而非結果。
  // testWidgets 的 fake async 下，某個測試中途啟動、卻隨測試結束而未完成的
  // asset 讀取，會把那個永不完成的 future 留在快取裡——後續測試再讀同一個
  // asset 就只能一直等它。先在 fake async 之外讀一次，快取的就是已完成的 future。
  setUpAll(() async {
    await rootBundle.loadString('assets/model_catalog.json');
  });

  // 首次啟動提示會呼叫 DeviceCapabilities.detect() 決定推薦哪些變體，
  // 那是一次 MethodChannel 往返；widget test 的 fake async 下若沒有 handler
  // 就不會有回覆，對話框永遠停在載入中。
  setUp(() {
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('com.truthlens/device'),
      (call) async => call.method == 'physicalMemoryMb' ? 16384 : null,
    );
  });

  tearDown(() {
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('com.truthlens/device'),
      null,
    );
  });

  testWidgets(
    'command grid workspace is default and original remains selectable',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(1400, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      SharedPreferences.setMockInitialValues({});
      final prefs = PreferencesService();
      await prefs.load();

      await tester.pumpWidget(_testApp(prefs));
      await tester.pump();

      expect(prefs.workspaceMode, WorkspaceMode.commandGrid);
      expect(find.text(AppVersion.displayVersion), findsOneWidget);
      expect(find.text('Analysis telemetry'), findsOneWidget);
      expect(find.text('Live findings'), findsOneWidget);

      await prefs.setWorkspaceMode(WorkspaceMode.original);
      await tester.pumpAndSettle();

      expect(
        find.text('Paste or type text to detect AI-generated content'),
        findsOneWidget,
      );
      expect(find.text(AppVersion.displayVersion), findsOneWidget);
      expect(find.byTooltip('More options'), findsOneWidget);
      await tester.tap(find.byTooltip('More options'));
      await tester.pumpAndSettle();
      expect(find.text('Switch workspace mode'), findsOneWidget);
      expect(find.text('Analysis telemetry'), findsNothing);
    },
  );

  testWidgets('行動網路下有必要模型待下載時只詢問一次，不讓使用者挑模型', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1400, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues({});
    final prefs = PreferencesService();
    await prefs.load();

    await tester.pumpWidget(_testApp(prefs, network: NetworkKind.cellular));
    await _pumpUntil(tester, () => find.byType(AlertDialog).evaluate().isNotEmpty);

    // 主畫面已在後面渲染——提示是覆蓋層，不是攔截頁。
    expect(find.text('Analysis telemetry'), findsOneWidget);
    expect(find.byType(CheckboxListTile), findsNothing,
        reason: '模型由 App 自動決定，不得要使用者勾選');

    await tester.tap(find.byType(TextButton).last);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(prefs.cellularModelDownloadAllowed, isFalse);
  });

  testWidgets('沒有自動安裝器時首次啟動不出現任何對話框', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1400, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues({});
    final prefs = PreferencesService();
    await prefs.load();

    await tester.pumpWidget(_testApp(prefs));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('Analysis telemetry'), findsOneWidget);
  });
}

/// 推進真實的非同步（asset 讀取、MethodChannel 回覆）直到條件成立。
/// pumpAndSettle 的內圈不讓出真正的事件迴圈，所以要搭配 runAsync。
Future<void> _pumpUntil(WidgetTester tester, bool Function() done) async {
  for (var i = 0; i < 40; i++) {
    if (done()) return;
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Widget _testApp(PreferencesService prefs, {NetworkKind? network}) {
  // 明確共用同一組實例：catalog 若沒拿到 MockClient 就會去打真實網路
  // （8 秒逾時），首次啟動提示的載入時間會跟著變成不可預測。
  final modelManager = _FakeModelManager();
  final catalogService = ModelCatalogService(
    client: MockClient((_) async => http.Response('', 404)),
  );
  final provisioner = ModelProvisioner(
    catalogService: catalogService,
    modelManager: modelManager,
  );

  return MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: prefs),
      ChangeNotifierProvider<ModelManager>.value(value: modelManager),
      Provider.value(value: catalogService),
      Provider.value(value: provisioner),
      if (network != null)
        ChangeNotifierProvider<ModelAutoInstaller?>.value(
          value: ModelAutoInstaller(
            modelManager: modelManager,
            catalogService: catalogService,
            prefs: prefs,
            network: _FixedNetwork(network),
            detectDevice: () async => DeviceCapabilities(
              totalRamMb: 16384,
              processors: 8,
              platform: 'ios',
              ramMeasured: true,
            ),
          ),
        ),
    ],
    child: MaterialApp(
      locale: const Locale('en'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const HomeScreen(),
    ),
  );
}

class _FakeModelManager extends ModelManager {
  _FakeModelManager()
    : super(
        client: MockClient((_) async => http.Response('', 404)),
        modelsDir: Directory.systemTemp.createTempSync('truthlens_home_'),
      );

  @override
  Future<void> checkForUpdates(ModelCatalogService catalogService) async {}
}

class _FixedNetwork implements NetworkProbe {
  final NetworkKind kind;
  _FixedNetwork(this.kind);

  @override
  Future<NetworkKind> current() async => kind;

  @override
  Stream<NetworkKind> get changes => const Stream.empty();
}
