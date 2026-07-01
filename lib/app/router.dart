import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/dashboard/presentation/dashboard_screen.dart';

Widget _dashboardBuilder(BuildContext context, GoRouterState state) {
  return const DashboardScreen();
}

final GoRouter appRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: _dashboardBuilder,
    ),
  ],
);
