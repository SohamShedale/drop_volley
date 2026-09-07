import 'package:drop_volley/app/router/app_page.dart';
import 'package:drop_volley/app/router/app_routes.dart';
import 'package:drop_volley/app/router/route_names.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/features/auth/presentation/screens/login_screen.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:drop_volley/features/splash/presentation/screens/splash_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Manages entire application's screen routing
final class AppRouter {
  AppRouter._();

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
    routes: [
      _buildRoute(
        path: AppRoutes.splash,
        name: RouteNames.splash,
        builder: (context, state) => BlocProvider(create: (_) => getIt<SplashBloc>(), child: const SplashScreen()),
      ),
      _buildRoute(path: AppRoutes.login, name: RouteNames.login, builder: (context, state) => const LoginScreen()),
      _buildRoute(path: AppRoutes.matches, name: RouteNames.matches, builder: (context, state) => Placeholder()),
    ],
  );
}
