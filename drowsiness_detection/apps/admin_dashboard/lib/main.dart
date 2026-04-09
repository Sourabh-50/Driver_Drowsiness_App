import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/dashboard_theme.dart';
import 'core/router/dashboard_router.dart';

void main() {
  runApp(
    const ProviderScope(
      child: AdminDashboardApp(),
    ),
  );
}

class AdminDashboardApp extends ConsumerWidget {
  const AdminDashboardApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(dashboardRouterProvider);
    
    return MaterialApp.router(
      title: 'DrowsyGuard Admin',
      debugShowCheckedModeBanner: false,
      theme: DashboardTheme.lightTheme,
      darkTheme: DashboardTheme.darkTheme,
      themeMode: ThemeMode.dark,
      routerConfig: router,
    );
  }
}
