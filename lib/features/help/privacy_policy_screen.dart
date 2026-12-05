import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../l10n/generated/app_localizations.dart';

/// 隱私權政策頁：依目前執行的平台（iOS／iPadOS、macOS、Android、Windows）
/// 呈現對應的權限與儲存說明，內容需與實際功能行為一致。完整版另託管於
/// universal-flow.net（見 `AppLinks.privacyPolicy`）。
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  static const _lastUpdated = '2026-12-05';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final platform = _PolicyPlatform.current();
    final policy = _policy(l10n, platform);
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.privacyAppBarTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    LucideIcons.shieldCheck,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.privacyPlatformTitle(platform.label(l10n)),
                          style: textTheme.titleMedium,
                        ),
                        Text(
                          l10n.privacyLastUpdated(_lastUpdated),
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          for (final section in policy) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(section.title, style: textTheme.titleSmall),
                    const SizedBox(height: 8),
                    for (final p in section.paragraphs)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(p, style: const TextStyle(height: 1.5)),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              l10n.privacyDisclaimer,
              style: textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PolicySection {
  final String title;
  final List<String> paragraphs;
  const _PolicySection(this.title, this.paragraphs);
}

enum _PolicyPlatform {
  apple,
  mac,
  android,
  windows,
  other;

  static _PolicyPlatform current() {
    if (Platform.isIOS) return apple;
    if (Platform.isMacOS) return mac;
    if (Platform.isAndroid) return android;
    if (Platform.isWindows) return windows;
    return other;
  }

  String label(AppLocalizations l10n) => switch (this) {
    apple => 'iPhone／iPad',
    mac => 'Mac',
    android => 'Android',
    windows => 'Windows',
    other => l10n.privacyGenericPlatformName,
  };

  bool get isApple => this == apple || this == mac;
}

List<_PolicySection> _policy(AppLocalizations l10n, _PolicyPlatform platform) {
  final overview = switch (platform) {
    _PolicyPlatform.apple => _PolicySection(l10n.privacySectionOverviewIos, [
      l10n.privacyIosOverview1,
      l10n.privacyIosOverview2,
    ]),
    _PolicyPlatform.mac => _PolicySection(l10n.privacySectionOverviewMacos, [
      l10n.privacyIosOverview1,
      l10n.privacyMacosOverview1,
      l10n.privacyMacosOverview2,
    ]),
    _PolicyPlatform.android => _PolicySection(
      l10n.privacySectionOverviewAndroid,
      [l10n.privacyAndroidOverview1, l10n.privacyAndroidOverview2],
    ),
    _PolicyPlatform.windows || _PolicyPlatform.other => _PolicySection(
      l10n.privacySectionOverviewWindows,
      [l10n.privacyWindowsOverview1, l10n.privacyWindowsOverview2],
    ),
  };
  final remove = switch (platform) {
    _PolicyPlatform.apple => l10n.privacyRemoveIos,
    _PolicyPlatform.mac => l10n.privacyRemoveMacos,
    _PolicyPlatform.android => l10n.privacyRemoveAndroid,
    _PolicyPlatform.windows ||
    _PolicyPlatform.other => l10n.privacyRemoveWindows,
  };
  return [
    overview,
    _PolicySection(l10n.privacySectionDataHandling, [
      l10n.privacyDataHandling1,
      l10n.privacyDataHandling2,
      l10n.privacyDataHandling3,
      if (platform.isApple) l10n.privacyPurchaseApple,
    ]),
    _PolicySection(l10n.privacySectionNetwork, [
      l10n.privacyNetworkIntro,
      l10n.privacyNetwork1,
      l10n.privacyNetwork2,
      l10n.privacyNetwork3,
      l10n.privacyNetwork4,
    ]),
    _PolicySection(l10n.privacySectionRights, [
      // 中文、日文句中不加空白；其他語系以空白連接兩段。
      const {'zh', 'ja'}.contains(l10n.localeName.split('_').first)
          ? '${l10n.privacyRightsIntro}$remove'
          : '${l10n.privacyRightsIntro} $remove',
    ]),
  ];
}
