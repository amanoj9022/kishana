import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/pages/splash_screen.dart';
import '../features/auth/pages/onboarding_page.dart';
import '../features/auth/pages/login_page.dart';
import '../features/auth/pages/otp_page.dart';
import '../features/home/pages/home_page.dart';
import '../features/home/pages/weather_detail_page.dart';
import '../features/home/pages/notifications_page.dart';
import '../features/scanner/pages/scanner_page.dart';
import '../features/scanner/pages/scan_history_page.dart';
import '../features/ai_detection/pages/detection_result_page.dart';
import '../features/recommendation/pages/recommendation_page.dart';
import '../features/forecasting/pages/forecast_page.dart';
import '../features/assistant/pages/assistant_page.dart';
import '../features/alerts/pages/alerts_page.dart';
import '../features/alerts/pages/community_report_page.dart';
import '../features/marketplace/pages/marketplace_page.dart';
import '../features/marketplace/pages/product_detail_page.dart';
import '../features/marketplace/pages/cart_page.dart';
import '../features/marketplace/pages/order_confirmation_page.dart';
import '../features/dashboard/pages/dashboard_page.dart';
import '../features/dashboard/pages/profile_edit_page.dart';
import '../widgets/app_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    routes: [
      // ─── Pre-Auth Routes ───
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/otp',
        name: 'otp',
        builder: (context, state) {
          final phone = state.extra as String? ?? '';
          return OtpPage(phoneNumber: phone);
        },
      ),

      // ─── Main Shell with Bottom Navigation ───
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            name: 'home',
            pageBuilder: (context, state) => CustomTransitionPage(
              child: const HomePage(),
              transitionsBuilder: (context, anim, secondaryAnim, child) =>
                  FadeTransition(opacity: anim, child: child),
            ),
          ),
          GoRoute(
            path: '/alerts',
            name: 'alerts',
            pageBuilder: (context, state) => CustomTransitionPage(
              child: const AlertsPage(),
              transitionsBuilder: (context, anim, secondaryAnim, child) =>
                  FadeTransition(opacity: anim, child: child),
            ),
          ),
          GoRoute(
            path: '/assistant',
            name: 'assistant',
            pageBuilder: (context, state) => CustomTransitionPage(
              child: const AssistantPage(),
              transitionsBuilder: (context, anim, secondaryAnim, child) =>
                  FadeTransition(opacity: anim, child: child),
            ),
          ),
          GoRoute(
            path: '/marketplace',
            name: 'marketplace',
            pageBuilder: (context, state) => CustomTransitionPage(
              child: const MarketplacePage(),
              transitionsBuilder: (context, anim, secondaryAnim, child) =>
                  FadeTransition(opacity: anim, child: child),
            ),
          ),
          GoRoute(
            path: '/dashboard',
            name: 'dashboard',
            pageBuilder: (context, state) => CustomTransitionPage(
              child: const DashboardPage(),
              transitionsBuilder: (context, anim, secondaryAnim, child) =>
                  FadeTransition(opacity: anim, child: child),
            ),
          ),
        ],
      ),

      // ─── Feature Routes (no bottom nav) ───
      GoRoute(
        path: '/scanner',
        name: 'scanner',
        builder: (context, state) => const ScannerPage(),
      ),
      GoRoute(
        path: '/scan-history',
        name: 'scan-history',
        builder: (context, state) => const ScanHistoryPage(),
      ),
      GoRoute(
        path: '/detection-result',
        name: 'detection-result',
        builder: (context, state) => const DetectionResultPage(),
      ),
      GoRoute(
        path: '/recommendation',
        name: 'recommendation',
        builder: (context, state) => const RecommendationPage(),
      ),
      GoRoute(
        path: '/forecast',
        name: 'forecast',
        builder: (context, state) => const ForecastPage(),
      ),
      GoRoute(
        path: '/weather-detail',
        name: 'weather-detail',
        builder: (context, state) => const WeatherDetailPage(),
      ),
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => const NotificationsPage(),
      ),
      GoRoute(
        path: '/community-report',
        name: 'community-report',
        builder: (context, state) => const CommunityReportPage(),
      ),
      GoRoute(
        path: '/product/:id',
        name: 'product-detail',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return ProductDetailPage(productId: id);
        },
      ),
      GoRoute(
        path: '/cart',
        name: 'cart',
        builder: (context, state) => const CartPage(),
      ),
      GoRoute(
        path: '/order-confirmation/:orderId',
        name: 'order-confirmation',
        builder: (context, state) {
          final orderId = state.pathParameters['orderId'] ?? '';
          return OrderConfirmationPage(orderId: orderId);
        },
      ),
      GoRoute(
        path: '/profile-edit',
        name: 'profile-edit',
        builder: (context, state) => const ProfileEditPage(),
      ),
    ],
  );
});
