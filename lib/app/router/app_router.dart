import 'package:drop_volley/app/router/app_routes.dart';
import 'package:drop_volley/app/router/route_names.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Manages entire application's screen routing
final class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [GoRoute(path: AppRoutes.splash, name: RouteNames.splash, builder: (context, state) => Placeholder())],
  );
}
