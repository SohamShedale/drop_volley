import 'package:drop_volley/app/app_shell_scaffold.dart';
import 'package:drop_volley/app/router/app_page.dart';
import 'package:drop_volley/app/router/app_path_parameters.dart';
import 'package:drop_volley/app/router/app_routes.dart';
import 'package:drop_volley/app/router/go_router_refresh_notifier.dart';
import 'package:drop_volley/app/router/navigation_shell_scope.dart';
import 'package:drop_volley/app/router/route_names.dart';
import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/auth/presentation/screens/login_screen.dart';
import 'package:drop_volley/features/following/presentation/screens/following_screen.dart';
import 'package:drop_volley/features/guide/prsentation/screens/guide_screen.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/presentation/screens/match_details_screen.dart';
import 'package:drop_volley/features/matches/presentation/screens/matches_screen.dart';
import 'package:drop_volley/features/rankings/presentation/screens/rankings_screen.dart';
import 'package:drop_volley/features/settings/presentation/screens/contact_us_screen.dart';
import 'package:drop_volley/features/settings/presentation/screens/language_screen.dart';
import 'package:drop_volley/features/settings/presentation/screens/settings_screen.dart';
import 'package:drop_volley/features/settings/presentation/screens/theme_screen.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_state.dart';
import 'package:drop_volley/features/splash/presentation/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Manages entire application's screen routing
final class AppRouter {
  AppRouter._();

  // Keys
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _matchesRootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'matchesTab');
  static final _rankingsRootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'rankingsTab');
  static final _followingRootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'followingTab');
  static final _guideRootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'guideTab');
  static final _settingsRootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'settingsTab');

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

  static GoRouter createRouter({required AuthBloc authBloc, required SplashBloc splashBloc}) {
    return GoRouter(
      initialLocation: AppRoutes.splash,
      navigatorKey: _rootNavigatorKey,
      refreshListenable: GoRouterRefreshNotifier([authBloc.stream, splashBloc.stream]),
      redirect: (context, state) {
        final authState = authBloc.state;
        final splashState = splashBloc.state;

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

        if ((authState is AuthUnauthenticated || authState is AuthAccountDeleted || authState is AuthFailure) &&
            !isLogin) {
          return AppRoutes.login;
        }

        return null;
      },
      routes: [
        _buildRoute(
          path: AppRoutes.splash,
          name: RouteNames.splash,
          builder: (context, state) => BlocProvider.value(value: splashBloc, child: const SplashScreen()),
        ),
        _buildRoute(path: AppRoutes.login, name: RouteNames.login, builder: (context, state) => const LoginScreen()),

        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return NavigationShellScope(
              navigationShell: navigationShell,
              child: AppShellScaffold(navigationShell: navigationShell),
            );
          },
          branches: [
            /// [Matches] tab
            StatefulShellBranch(
              navigatorKey: _matchesRootNavigatorKey,
              routes: [
                _buildRoute(
                  path: AppRoutes.matches,
                  name: RouteNames.matches,
                  builder: (context, state) => const MatchesScreen(key: WidgetKeys.matchesScreen),
                  routes: [
                    _buildRoute(
                      path: AppRoutes.matcheDetails,
                      name: RouteNames.matchDetails,
                      builder: (context, state) {
                        final tournamentName = state.pathParameters[AppPathParameters.tournamentName] ?? '';
                        final tournamentType = state.uri.queryParameters[AppPathParameters.tournamentType] ?? '';
                        final matchEntity = state.extra is MatchEntity ? state.extra as MatchEntity : null;
                        return MatchDetailsScreen(
                          tournamentName: tournamentName,
                          tournamentType: tournamentType,
                          matchEntity: matchEntity,
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),

            /// [Rankings] tab
            StatefulShellBranch(
              navigatorKey: _rankingsRootNavigatorKey,
              routes: [
                _buildRoute(
                  path: AppRoutes.rankings,
                  name: RouteNames.rankings,
                  builder: (context, state) => const RankingsScreen(),
                ),
              ],
            ),

            /// [Following] tab
            StatefulShellBranch(
              navigatorKey: _followingRootNavigatorKey,
              routes: [
                _buildRoute(
                  path: AppRoutes.following,
                  name: RouteNames.following,
                  builder: (context, state) => const FollowingScreen(),
                ),
              ],
            ),

            /// [Guide] tab
            StatefulShellBranch(
              navigatorKey: _guideRootNavigatorKey,
              routes: [
                _buildRoute(
                  path: AppRoutes.guide,
                  name: RouteNames.guide,
                  builder: (context, state) => const GuideScreen(),
                ),
              ],
            ),

            /// [Settings] tab
            StatefulShellBranch(
              navigatorKey: _settingsRootNavigatorKey,
              routes: [
                _buildRoute(
                  path: AppRoutes.settings,
                  name: RouteNames.settings,
                  builder: (context, state) => const SettingsScreen(),
                  routes: [
                    _buildRoute(path: 'theme', name: RouteNames.theme, builder: (_, _) => const ThemeScreen()),
                    _buildRoute(path: 'language', name: RouteNames.language, builder: (_, _) => const LanguageScreen()),
                    _buildRoute(
                      path: 'contact-us',
                      name: RouteNames.contactUs,
                      builder: (_, _) => ContactUsScreen(supportEmailAddress: AppConstants.supportEmailAddress),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
