import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/app_links.dart';
import '../../core/services/entitlement_service.dart';
import '../../l10n/generated/app_localizations.dart';

/// 試用結束後若無法分析，導向付費牆並回傳 false。
/// 非 Apple 平台、試用期內、已購買都直接回傳 true。
Future<bool> ensureCanAnalyze(BuildContext context) async {
  // 找不到 provider（例如獨立的 widget 測試）視同不收費。
  final entitlement = context.read<EntitlementService?>();
  if (entitlement == null || entitlement.canAnalyze) return true;
  await context.push('/pro');
  return entitlement.canAnalyze;
}

/// 專業版付費牆：試用剩餘天數、購買、恢復購買（審核準則 3.1.1）。
/// 只在 Apple 平台可到達；其他平台由 [EntitlementService.paywallEnabled] 擋下。
class PaywallScreen extends StatelessWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final entitlement = context.watch<EntitlementService>();
    final status = entitlement.status;
    final product = entitlement.product;

    final (
      IconData statusIcon,
      String statusText,
      Color statusColor,
    ) = switch (status) {
      EntitlementStatus.pro => (
        Icons.verified_rounded,
        l10n.proStatusPurchased,
        theme.colorScheme.primary,
      ),
      EntitlementStatus.expired => (
        Icons.lock_clock_rounded,
        l10n.proStatusExpired,
        theme.colorScheme.error,
      ),
      _ => (
        Icons.hourglass_top_rounded,
        l10n.proStatusTrial(entitlement.trialDaysLeft),
        theme.colorScheme.tertiary,
      ),
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.proTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Icon(
                  Icons.workspace_premium_rounded,
                  size: 64,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.proTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.proSubtitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 20),
                Card(
                  child: ListTile(
                    leading: Icon(statusIcon, color: statusColor),
                    title: Text(statusText),
                    subtitle: status == EntitlementStatus.pro
                        ? null
                        : Text(l10n.proLockedExplain(StoreConfig.trialDays)),
                  ),
                ),
                const SizedBox(height: 12),
                for (final (icon, text) in [
                  (Icons.all_inclusive_rounded, l10n.proFeatureAnalysis),
                  (Icons.fact_check_outlined, l10n.proFeatureReports),
                  (Icons.lock_outline_rounded, l10n.proFeaturePrivacy),
                ])
                  ListTile(dense: true, leading: Icon(icon), title: Text(text)),
                const SizedBox(height: 20),
                if (status != EntitlementStatus.pro) ...[
                  FilledButton(
                    onPressed: entitlement.busy
                        ? null
                        : () => _purchase(context, entitlement),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                    child: entitlement.busy
                        ? const SizedBox.square(
                            dimension: 22,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : Text(
                            product == null
                                ? l10n.proBuyButtonNoPrice
                                : l10n.proBuyButton(product.displayPrice),
                          ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.proOneTimeNote,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                ],
                OutlinedButton(
                  onPressed: entitlement.busy
                      ? null
                      : () => _restore(context, entitlement),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: Text(l10n.proRestoreButton),
                ),
                const SizedBox(height: 16),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  children: [
                    TextButton(
                      onPressed: () => _openExternal(
                        AppLinks.privacyPolicy(Localizations.localeOf(context)),
                      ),
                      child: Text(l10n.settingsPrivacyPolicyWebLink),
                    ),
                    TextButton(
                      onPressed: () => _openExternal(
                        AppLinks.support(Localizations.localeOf(context)),
                      ),
                      child: Text(l10n.settingsSupportLink),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 解鎖後離開付費牆：試用到期時它是唯一的頁面（無上一頁），改回首頁。
  void _leave(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/');
    }
  }

  // 與設定頁一致：外部網址交給系統瀏覽器
  Future<void> _openExternal(Uri uri) =>
      launchUrl(uri, mode: LaunchMode.externalApplication);

  Future<void> _purchase(
    BuildContext context,
    EntitlementService entitlement,
  ) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    if (entitlement.product == null) {
      await entitlement.refreshFromStore();
      if (entitlement.product == null) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.proStoreUnavailable)),
        );
        return;
      }
    }
    final outcome = await entitlement.purchasePro();
    final message = switch (outcome) {
      PurchaseOutcome.purchased => l10n.proPurchaseSuccess,
      PurchaseOutcome.pending => l10n.proPurchasePending,
      PurchaseOutcome.failed => l10n.proPurchaseFailed,
      PurchaseOutcome.cancelled => null,
    };
    if (message != null) {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
    if (outcome == PurchaseOutcome.purchased && context.mounted) {
      _leave(context);
    }
  }

  Future<void> _restore(
    BuildContext context,
    EntitlementService entitlement,
  ) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    String message;
    try {
      final restored = await entitlement.restorePurchases();
      message = restored ? l10n.proRestoreSuccess : l10n.proRestoreNone;
      if (restored && context.mounted) _leave(context);
    } catch (_) {
      message = l10n.proRestoreFailed;
    }
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}

/// 設定面板中的專業版狀態列；非 Apple 平台不顯示（回傳空白）。
class ProStatusTile extends StatelessWidget {
  const ProStatusTile({super.key});

  @override
  Widget build(BuildContext context) {
    final entitlement = context.watch<EntitlementService?>();
    if (entitlement == null || !entitlement.paywallEnabled) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final subtitle = switch (entitlement.status) {
      EntitlementStatus.pro => l10n.proStatusPurchased,
      EntitlementStatus.expired => l10n.proStatusExpired,
      _ => l10n.proStatusTrial(entitlement.trialDaysLeft),
    };
    return ListTile(
      leading: Icon(
        entitlement.isPro
            ? Icons.verified_rounded
            : Icons.workspace_premium_rounded,
      ),
      title: Text(l10n.proTitle),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => context.push('/pro'),
    );
  }
}
