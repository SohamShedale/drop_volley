import 'package:drop_volley/app/router/app_page.dart';
import 'package:drop_volley/app/router/app_routes.dart';
import 'package:drop_volley/app/router/route_names.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:drop_volley/features/splash/presentation/screens/splash_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Manages entire application's screen routing
final class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: RouteNames.splash,
        pageBuilder: (context, state) => AppPage.fade(
          key: state.pageKey,
          child: BlocProvider(create: (_) => getIt<SplashBloc>(), child: SplashScreen()),
        ),
      ),
      GoRoute(path: AppRoutes.login, name: RouteNames.login, builder: (context, state) => Placeholder()),
      GoRoute(path: AppRoutes.matches, name: RouteNames.matches, builder: (context, state) => Placeholder()),
    ],
  );
}
