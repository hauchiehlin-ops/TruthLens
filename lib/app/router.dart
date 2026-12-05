import 'package:go_router/go_router.dart';

import '../core/models/analysis_request.dart';
import '../core/services/entitlement_service.dart';
import '../core/models/detection_result.dart';
import '../features/help/help_screen.dart';
import '../features/help/privacy_policy_screen.dart';
import '../features/history/history_screen.dart';
import '../features/home/home_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/paywall/paywall_screen.dart';
import '../features/report/report_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/workspace/workspace_screen.dart';

/// 試用結束且未購買時仍可開啟的頁面：付費牆本身，以及審核要求隨時可讀的隱私權政策與說明。
const paywallExemptRoutes = {'/pro', '/privacy', '/help'};

/// 試用結束且未購買（僅 Apple 平台）時，除 [paywallExemptRoutes] 外一律導向付費牆。
String? paywallRedirect(EntitlementService? entitlement, String location) {
  if (entitlement == null || entitlement.canAnalyze) return null;
  return paywallExemptRoutes.contains(location) ? null : '/pro';
}

GoRouter createRouter({
  required String initialLocation,
  bool promptModelOnFirstRun = false,
  EntitlementService? entitlement,
}) => GoRouter(
  initialLocation: initialLocation,
  // 購買／恢復／試用到期都會通知，讓目前頁面立即重新判斷。
  refreshListenable: entitlement,
  redirect: (_, state) => paywallRedirect(entitlement, state.matchedLocation),
  routes: [
    GoRoute(
      path: '/',
      builder: (_, _) =>
          HomeScreen(promptModelOnFirstRun: promptModelOnFirstRun),
    ),
    GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingScreen()),
    GoRoute(
      path: '/analysis',
      builder: (_, state) {
        final extra = state.extra;
        return WorkspaceScreen(
          initialRequest: extra is AnalysisRequest
              ? extra
              : AnalysisRequest(text: extra as String),
          autoStart: true,
        );
      },
    ),
    GoRoute(
      path: '/report',
      builder: (_, state) =>
          ReportScreen(result: state.extra as DetectionResult),
    ),
    GoRoute(path: '/history', builder: (_, _) => const HistoryScreen()),
    GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen()),
    GoRoute(path: '/models', builder: (_, _) => const ModelManagerScreen()),
    GoRoute(path: '/help', builder: (_, _) => const HelpScreen()),
    GoRoute(path: '/privacy', builder: (_, _) => const PrivacyPolicyScreen()),
    GoRoute(path: '/pro', builder: (_, _) => const PaywallScreen()),
  ],
);
