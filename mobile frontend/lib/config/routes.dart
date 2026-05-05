import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../screens/public/splash_screen.dart';
import '../screens/public/marketing_screen.dart';
import '../screens/public/login_screen.dart';
import '../screens/public/register_screen.dart';
import '../screens/public/forgot_password_screen.dart';
import '../screens/public/reset_password_screen.dart';
import '../screens/public/email_verification_screen.dart';

import '../screens/farmer/farmer_shell.dart';
import '../screens/farmer/dashboard_screen.dart';
import '../screens/farmer/diagnosis_screen.dart';
import '../screens/farmer/history_screen.dart';
import '../screens/farmer/weather_screen.dart';
import '../screens/farmer/profile_screen.dart';

import '../screens/farmer/diagnosis_result_screen.dart';
import '../screens/farmer/diagnosis_detail_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorDashboardKey = GlobalKey<NavigatorState>(debugLabel: 'shellDashboard');
final _shellNavigatorDiagnosisKey = GlobalKey<NavigatorState>(debugLabel: 'shellDiagnosis');
final _shellNavigatorHistoryKey = GlobalKey<NavigatorState>(debugLabel: 'shellHistory');
final _shellNavigatorWeatherKey = GlobalKey<NavigatorState>(debugLabel: 'shellWeather');
final _shellNavigatorProfileKey = GlobalKey<NavigatorState>(debugLabel: 'shellProfile');

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/splash',
  routes: [
    // --- Public Routes ---
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/marketing',
      builder: (context, state) => const MarketingScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      path: '/reset-password',
      builder: (context, state) => const ResetPasswordScreen(),
    ),
    GoRoute(
      path: '/email-verification',
      builder: (context, state) => const EmailVerificationScreen(),
    ),

    // --- Farmer Routes (Shell) ---
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return FarmerShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          navigatorKey: _shellNavigatorDashboardKey,
          routes: [
            GoRoute(
              path: '/dashboard',
              builder: (context, state) => const DashboardScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellNavigatorDiagnosisKey,
          routes: [
            GoRoute(
              path: '/diagnosis',
              builder: (context, state) => const DiagnosisScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellNavigatorHistoryKey,
          routes: [
            GoRoute(
              path: '/history',
              builder: (context, state) => const HistoryScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellNavigatorWeatherKey,
          routes: [
            GoRoute(
              path: '/weather',
              builder: (context, state) => const WeatherScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _shellNavigatorProfileKey,
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),

    // --- Sub-screens (Without Bottom Nav) ---
    GoRoute(
      path: '/diagnosis-result',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final isSick = state.uri.queryParameters['status'] == 'sick';
        return DiagnosisResultScreen(isSick: isSick);
      },
    ),
    GoRoute(
      path: '/diagnosis-detail/:id',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '0';
        return DiagnosisDetailScreen(diagnosisId: id);
      },
    ),
  ],
  redirect: (context, state) {
    // Basic redirect logic - this should be expanded based on AuthProvider
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final isAuth = authProvider.isAuthenticated;
    final isGoingToAuth = state.matchedLocation == '/login' || 
                          state.matchedLocation == '/register' ||
                          state.matchedLocation == '/marketing' ||
                          state.matchedLocation == '/splash' ||
                          state.matchedLocation == '/forgot-password' ||
                          state.matchedLocation == '/reset-password' ||
                          state.matchedLocation == '/email-verification';

    if (!isAuth && !isGoingToAuth) {
      // return '/marketing'; // Commented out to allow free navigation for UI building/testing
      return null; 
    }
    
    if (isAuth && isGoingToAuth && state.matchedLocation != '/splash') {
      return '/dashboard';
    }

    return null;
  },
);
