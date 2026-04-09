import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/screens/splash_screen.dart';
import '../../presentation/screens/auth/welcome_screen.dart';
import '../../presentation/screens/auth/sign_in_screen.dart';
import '../../presentation/screens/auth/create_account_screen.dart';
import '../../presentation/screens/auth/otp_screen.dart';
import '../../presentation/screens/main_shell.dart';
import '../../presentation/screens/settings_screen.dart';
import '../../presentation/screens/alert_history_screen.dart';
import '../../presentation/screens/trip_summary_screen.dart';
import '../../presentation/screens/detailed_report_screen.dart';

/// App router provider using GoRouter for declarative navigation
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    routes: [
      // Splash
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Auth Routes
      GoRoute(
        path: '/welcome',
        name: 'welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/sign-in',
        name: 'sign-in',
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: '/create-account',
        name: 'create-account',
        builder: (context, state) => const CreateAccountScreen(),
      ),
      GoRoute(
        path: '/otp',
        name: 'otp',
        builder: (context, state) => const OtpScreen(),
      ),
      
      // Main App (with bottom nav)
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const MainShell(),
        routes: [
          GoRoute(
            path: 'alerts',
            name: 'alerts',
            builder: (context, state) => const AlertHistoryScreen(),
          ),
          GoRoute(
            path: 'settings',
            name: 'settings',
            builder: (context, state) => const SettingsScreen(),
          ),
          GoRoute(
            path: 'trip/:tripId',
            name: 'trip-summary',
            builder: (context, state) => TripSummaryScreen(
              tripId: state.pathParameters['tripId']!,
            ),
          ),
          GoRoute(
            path: 'detailed-report',
            name: 'detailed-report',
            builder: (context, state) => const DetailedReportScreen(),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      backgroundColor: const Color(0xFF0D1421),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.white54),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              '${state.uri}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white54),
            ),
          ],
        ),
      ),
    ),
  );
});
