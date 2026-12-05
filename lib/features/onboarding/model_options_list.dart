import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/detection/model_catalog.dart';
import '../../core/detection/model_manager.dart';
import '../../core/detection/model_provisioner.dart';
import '../../core/detection/model_display_names.dart';
import '../../l10n/generated/app_localizations.dart';

/// 模型清單（設定的模型頁）：列出各角色的模型與安裝狀態。
///
/// 必要模型由 [ModelAutoInstaller] 自動安裝、更新，分析時依文件語言與文體自動
/// 選用，使用者不能也不必手動挑選或鎖定。只有標為選用（容量大、效能較佳）的
/// 增強模型提供下載與刪除按鈕。
class ModelOptionsList extends StatelessWidget {
  final List<ProvisionPlan> plans;
  const ModelOptionsList({super.key, required this.plans});

  static String sizeLabel(int bytes) => bytes >= 1024 * 1024 * 1024
      ? '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB'
      : '${(bytes / (1024 * 1024)).round()} MB';

  static String roleLabel(
    String role,
    String fallback,
    AppLocalizations l10n,
  ) => switch (role) {
    'transformer' => l10n.settingsEngineTransformerTitle,
    'statistical' => l10n.settingsEngineStatisticalTitle,
    'stylometry' => l10n.settingsEngineStylometryTitle,
    'adversarial' => l10n.settingsEngineAdversarialTitle,
    'llm' => l10n.settingsEngineLlmTitle,
    _ => fallback,
  };

  /// 變體的顯示名稱，依介面語系在地化。
  ///
  /// 這裡原本是一張寫死英文的覆寫表：表中有的顯示英文、沒有的落回 catalog 的
  /// 中文，於是英文介面下模型清單中英混雜。改由 [localizedModelName] 統一處理，
  /// 未知變體才回退 catalog 名稱。
  static String variantLabel(ModelVariant variant, AppLocalizations l10n) =>
      localizedModelName(variant.id, variant.name, l10n);

  static String? variantDescription(
    String role,
    ModelVariant variant,
    AppLocalizations l10n,
  ) {
    if (variant.id.startsWith('hf_')) {
      return l10n.reportCommunityDiscoveredTag;
    }
    return switch (role) {
      'transformer' => l10n.settingsEngineTransformerSubtitle,
      'statistical' => l10n.settingsEngineStatisticalSubtitle,
      'stylometry' => l10n.settingsEngineStylometrySubtitle,
      'adversarial' => l10n.settingsEngineAdversarialSubtitle,
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
          child: Text(
            l10n.modelListAutoIntro,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        for (final plan in plans) _roleSection(context, plan),
      ],
    );
  }

  Widget _roleSection(BuildContext context, ProvisionPlan plan) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 6,
                  height: 28,
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    ModelOptionsList.roleLabel(plan.role, plan.roleName, l10n),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            for (final v in plan.variants) _VariantTile(plan: plan, variant: v),
          ],
        ),
      ),
    );
  }
}

class _VariantTile extends StatelessWidget {
  final ProvisionPlan plan;
  final ModelVariant variant;
  const _VariantTile({required this.plan, required this.variant});

  Future<void> _openPage() async {
    final url = variant.pageUrl;
    if (url != null) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Consumer<ModelManager>(
      builder: (context, manager, _) {
        final rs = manager.roleState(plan.role);
        final installed = manager.isVariantInstalled(plan.role, variant.id);
        final isActive = installed;
        final optional = variant.installPolicy == InstallPolicy.optional;
        final downloadingThis =
            rs?.transientState == InstallState.downloading &&
            rs?.downloadingVariantId == variant.id;
        final failedThis =
            rs?.transientState == InstallState.failed &&
            rs?.downloadingVariantId == variant.id;
        final scheme = Theme.of(context).colorScheme;

        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isActive
                ? scheme.primaryContainer.withValues(alpha: 0.18)
                : scheme.surfaceContainerHighest.withValues(alpha: 0.36),
            border: Border.all(
              color: isActive
                  ? scheme.primary
                  : scheme.outlineVariant,
              width: isActive ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      ModelOptionsList.variantLabel(variant, l10n),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Chip(
                    avatar: installed
                        ? const Icon(LucideIcons.checkCircle, size: 16)
                        : null,
                    label: Text(
                      optional
                          ? l10n.modelListOptionalChip
                          : l10n.modelListAutoChip,
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                l10n.modelListSizeLangRam(
                  ModelOptionsList.sizeLabel(variant.sizeBytes),
                  variant.languages.join('/'),
                  (variant.minRamMb / 1024).round(),
                  variant.version,
                ),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              if (ModelOptionsList.variantDescription(plan.role, variant, l10n)
                  case final description?)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              const SizedBox(height: 8),
              Divider(height: 16, color: scheme.outlineVariant),
              if (downloadingThis)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LinearProgressIndicator(value: rs?.progress),
                    const SizedBox(height: 4),
                    Text(
                      l10n.modelListDownloadingProgress(
                        ((rs?.progress ?? 0) * 100).round(),
                        ModelOptionsList.sizeLabel(
                          ((rs?.progress ?? 0) * variant.sizeBytes).round(),
                        ),
                        ModelOptionsList.sizeLabel(variant.sizeBytes),
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                )
              else
                _actions(
                  context,
                  manager,
                  l10n,
                  installed: installed,
                  optional: optional,
                  failed: failedThis,
                  error: rs?.error,
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _actions(
    BuildContext context,
    ModelManager manager,
    AppLocalizations l10n, {
    required bool installed,
    required bool optional,
    required bool failed,
    String? error,
  }) {
    final provisioner = context.read<ModelProvisioner>();
    final fits = plan.fitsDevice(variant);

    return Wrap(
      spacing: 8,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        // 必要模型：自動下載，不提供按鈕
        if (!installed && variant.isDownloadable && !optional && fits)
          Text(
            l10n.modelListAutoPending,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        // 選用增強模型：由使用者決定是否下載
        if (!installed && variant.isDownloadable && optional)
          FilledButton.tonalIcon(
            onPressed: () =>
                provisioner.downloadVariant(plan.role, variant, l10n: l10n),
            icon: Icon(LucideIcons.download, size: 18),
            label: Text(
              l10n.modelListDownloadButton(
                ModelOptionsList.sizeLabel(variant.sizeBytes),
              ),
            ),
          ),
        if (!installed && !variant.isDownloadable)
          Chip(label: Text(l10n.modelListComingSoonChip)),
        if (installed && optional)
          IconButton(
            icon: Icon(LucideIcons.trash),
            tooltip: l10n.modelListDeleteTooltip,
            onPressed: () => _confirmDelete(context, manager, l10n),
          ),
        if (variant.pageUrl != null)
          TextButton.icon(
            onPressed: _openPage,
            icon: Icon(LucideIcons.externalLink, size: 16),
            label: Text(l10n.modelListPageButton),
          ),
        if (!fits && !installed)
          Text(
            l10n.modelListMayExceedMemory,
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
              fontSize: 12,
            ),
          ),
        if (failed)
          Text(
            l10n.modelListFailedPrefix(error ?? ''),
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
              fontSize: 12,
            ),
          ),
      ],
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    ModelManager manager,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.modelListDeleteConfirmTitle),
        content: Text(
          l10n.modelListDeleteConfirmBody(
            ModelOptionsList.variantLabel(variant, l10n),
            ModelOptionsList.sizeLabel(variant.sizeBytes),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.commonDelete),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await manager.removeVariant(plan.role, variant.id);
    }
  }
}
