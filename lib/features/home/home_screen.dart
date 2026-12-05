import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/detection/model_auto_installer.dart';
import '../../core/detection/model_display_names.dart';
import '../../core/services/preferences_service.dart';
import '../../l10n/generated/app_localizations.dart';
import '../input/input_screen.dart';
import '../onboarding/model_prompt.dart';
import '../workspace/workspace_screen.dart';

/// Keeps the classic input page and the situation-center layouts on one route.
///
/// 也負責啟動模型自動安裝：必要模型在背景下載與更新，期間以頂端橫幅顯示進度；
/// 行動網路下只詢問一次是否現在下載。
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ModelAutoInstaller? _installer;
  bool _askingCellular = false;
  bool _bannerShown = false;

  @override
  void initState() {
    super.initState();
    _installer = context.read<ModelAutoInstaller?>();
    final installer = _installer;
    if (installer != null) {
      installer.addListener(_onInstallerChanged);
      WidgetsBinding.instance.addPostFrameCallback((_) => installer.start());
    }
  }

  @override
  void dispose() {
    _installer?.removeListener(_onInstallerChanged);
    super.dispose();
  }

  void _onInstallerChanged() {
    final installer = _installer;
    if (installer == null || !mounted) return;
    if (installer.needsCellularConsent && !_askingCellular) {
      _askCellular(installer);
    }
    _updateBanner(installer);
  }

  Future<void> _askCellular(ModelAutoInstaller installer) async {
    _askingCellular = true;
    final allow = await showCellularModelDownloadPrompt(
      context,
      installer.pendingBytes,
    );
    _askingCellular = false;
    if (allow != null) await installer.setCellularConsent(allow);
  }

  void _updateBanner(ModelAutoInstaller installer) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;
    final current = installer.current;
    if (current == null) {
      if (_bannerShown) {
        messenger.hideCurrentMaterialBanner();
        _bannerShown = false;
      }
      return;
    }
    final l10n = AppLocalizations.of(context);
    final name = localizedModelName(
      current.variant.id,
      current.variant.name,
      l10n,
    );
    messenger
      ..hideCurrentMaterialBanner()
      ..showMaterialBanner(
        MaterialBanner(
          leading: const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          content: Text(
            l10n.modelAutoDownloadingBanner(
              installer.completed + 1,
              installer.total,
              name,
            ),
          ),
          actions: [
            TextButton(
              onPressed: messenger.hideCurrentMaterialBanner,
              child: Text(l10n.commonClose),
            ),
          ],
        ),
      );
    _bannerShown = true;
  }

  @override
  Widget build(BuildContext context) {
    final mode = context.watch<PreferencesService>().workspaceMode;
    return switch (mode) {
      WorkspaceMode.original => const InputScreen(),
      WorkspaceMode.commandGrid ||
      WorkspaceMode.missionTimeline ||
      WorkspaceMode.evidenceCanvas => const WorkspaceScreen(),
    };
  }
}
