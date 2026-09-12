import 'package:drop_volley/app/router/app_page.dart';
import 'package:drop_volley/app/router/app_routes.dart';
import 'package:drop_volley/app/router/go_router_refresh_notifier.dart';
import 'package:drop_volley/app/router/route_names.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/auth/presentation/screens/login_screen.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_state.dart';
import 'package:drop_volley/features/splash/presentation/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Manages entire application's screen routing
final class AppRouter {
  AppRouter._();

  static final AuthBloc _authBloc = getIt<AuthBloc>();
  static final SplashBloc _splashBloc = getIt<SplashBloc>();

  static GoRoute _buildRoute({
    required String path,
    required String name,
    required GoRouterWidgetBuilder builder,
    List<RouteBase> routes = const <RouteBase>[],
  }) {
    return GoRoute(
      path: path,
      name: name,
      routes: routes,
      pageBuilder: (context, state) => AppPage.fade(key: state.pageKey, child: builder(context, state)),
    );
  }

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: GoRouterRefreshNotifier([_authBloc.stream, _splashBloc.stream]),
    redirect: (context, state) {
      final authState = _authBloc.state;
      final splashState = _splashBloc.state;

      final isSplash = state.matchedLocation == AppRoutes.splash;
      final isLogin = state.matchedLocation == AppRoutes.login;

      // 1. While splash is still running, keep the user on splash
      if (splashState is! SplashComplete) {
        return isSplash ? null : AppRoutes.splash;
      }

      // 2. Splash is done. If user is still on splash route, push them out
      if (isSplash) {
        return (authState is AuthAuthenticated) ? AppRoutes.matches : AppRoutes.login;
      }

      // 3. Normal auth guard for other pages
      if (authState is AuthAuthenticated && isLogin) {
        return AppRoutes.matches;
      }

      if ((authState is AuthUnauthenticated || authState is AuthFailure) && !isLogin) {
        return AppRoutes.login;
      }

      return null;
    },
    routes: [
      _buildRoute(
        path: AppRoutes.splash,
        name: RouteNames.splash,
        builder: (context, state) => BlocProvider.value(value: _splashBloc, child: const SplashScreen()),
      ),
      _buildRoute(path: AppRoutes.login, name: RouteNames.login, builder: (context, state) => const LoginScreen()),
      _buildRoute(
        path: AppRoutes.matches,
        name: RouteNames.matches,
        builder: (context, state) => Scaffold(body: Center(child: Text('Testing'))),
      ),
    ],
  );
}
