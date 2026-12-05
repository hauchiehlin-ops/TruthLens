import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:provider/provider.dart';

import 'app/router.dart';
import 'app/theme.dart';
import 'core/detection/model_auto_installer.dart';
import 'core/detection/model_catalog_service.dart';
import 'core/detection/model_manager.dart';
import 'core/detection/model_provisioner.dart';
import 'core/detection/orchestrator.dart';
import 'core/services/history_repository.dart';
import 'core/services/ocr_service.dart';
import 'core/services/calibration_service.dart';
import 'core/services/entitlement_service.dart';
import 'core/services/preferences_service.dart';
import 'core/utils/app_version.dart';
import 'l10n/generated/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  pdfrxFlutterInitialize();
  final prefs = PreferencesService();
  final calibration = CalibrationService();
  final entitlement = EntitlementService();
  final modelManager = ModelManager();
  final catalogService = ModelCatalogService();
  final provisioner = ModelProvisioner(
    catalogService: catalogService,
    modelManager: modelManager,
  );

  await Future.wait([
    AppVersion.init(),
    prefs.load(),
    calibration.load(),
    entitlement.load(),
  ]);
  await modelManager.refreshInstallStates();

  // 必要模型由 App 自動下載與更新，使用者不必挑選；首頁啟動後在背景進行。
  final installer = ModelAutoInstaller(
    modelManager: modelManager,
    catalogService: catalogService,
    prefs: prefs,
  );

  runApp(
    OmniTraceApp(
      prefs: prefs,
      modelManager: modelManager,
      provisioner: provisioner,
      calibration: calibration,
      entitlement: entitlement,
      initialLocation: '/',
      installer: installer,
    ),
  );
}

class OmniTraceApp extends StatelessWidget {
  final PreferencesService prefs;
  final ModelManager modelManager;
  final ModelProvisioner provisioner;
  final CalibrationService calibration;
  final EntitlementService entitlement;
  final String initialLocation;

  /// 自動安裝與更新模型；測試可不提供。
  final ModelAutoInstaller? installer;

  const OmniTraceApp({
    super.key,
    required this.prefs,
    required this.modelManager,
    required this.provisioner,
    required this.calibration,
    required this.entitlement,
    required this.initialLocation,
    this.installer,
  });

  @override
  Widget build(BuildContext context) {
    final router = createRouter(
      initialLocation: initialLocation,
      entitlement: entitlement,
    );
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: prefs),
        ChangeNotifierProvider.value(value: modelManager),
        ChangeNotifierProvider.value(value: calibration),
        ChangeNotifierProvider.value(value: entitlement),
        Provider.value(value: provisioner),
        Provider.value(value: provisioner.catalogService),
        if (installer != null) ChangeNotifierProvider.value(value: installer!),
        Provider(
          create: (_) => EnsembleOrchestrator(modelManager: modelManager),
        ),
        Provider(create: (_) => OcrService()),
        Provider(create: (_) => HistoryRepository()),
      ],
      child: Consumer<PreferencesService>(
        builder: (context, prefs, _) => MaterialApp.router(
          title: 'OmniTrace',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: prefs.themeMode,
          locale: prefs.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          localeResolutionCallback: (deviceLocale, supportedLocales) {
            if (deviceLocale == null) return supportedLocales.first;
            for (final l in supportedLocales) {
              if (l.languageCode == deviceLocale.languageCode &&
                  l.scriptCode == deviceLocale.scriptCode) {
                return l;
              }
            }
            for (final l in supportedLocales) {
              if (l.languageCode == deviceLocale.languageCode) return l;
            }
            // 裝置語系不在支援清單內時，回退至英文（專案預設介面語系）。
            return supportedLocales.firstWhere(
              (l) => l.languageCode == 'en',
              orElse: () => supportedLocales.first,
            );
          },
          routerConfig: router,
        ),
      ),
    );
  }
}
