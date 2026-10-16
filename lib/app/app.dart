import 'package:drop_volley/app/auth/auth_following_listener.dart';
import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/router/app_router.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/core/settings/settings_state.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/date_filter/date_selection_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/fixtures/fixtures_bloc.dart';
import 'package:drop_volley/features/matches/presentation/cubit/live_cubit.dart';
import 'package:drop_volley/features/player-profile/presentation/bloc/player_profile_details_bloc.dart';
import 'package:drop_volley/features/rankings/presentation/bloc/rankings_bloc.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class App extends StatefulWidget {
  const App({
    super.key,
    this.authBloc,
    this.settingsCubit,
    this.router,
    this.dateSelectionBloc,
    this.fixturesBloc,
    this.rankingsBloc,
    this.followingBloc,
    this._profileDetailsBloc,
    this.liveCubit,
  });

  final GoRouter? router;
  final AuthBloc? authBloc;
  final SettingsCubit? settingsCubit;
  final DateSelectionBloc? dateSelectionBloc;
  final FixturesBloc? fixturesBloc;
  final RankingsBloc? rankingsBloc;
  final FollowingBloc? followingBloc;
  final PlayerProfileDetailsBloc? _profileDetailsBloc;
  final LiveCubit? liveCubit;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final GoRouter _router;
  late final AuthBloc _authBloc;
  late final SettingsCubit _settingsCubit;
  late final DateSelectionBloc _dateSelectionBloc;
  late final FixturesBloc _fixturesBloc;
  late final RankingsBloc _rankingsBloc;
  late final FollowingBloc _followingBloc;
  late final bool _ownsRouter;
  late final LiveCubit _liveCubit;
  late final PlayerProfileDetailsBloc _profileDetailsBloc;

  @override
  void initState() {
    super.initState();
    _authBloc = widget.authBloc ?? getIt<AuthBloc>();
    _settingsCubit = widget.settingsCubit ?? getIt<SettingsCubit>();
    _dateSelectionBloc = widget.dateSelectionBloc ?? getIt<DateSelectionBloc>();
    _fixturesBloc = widget.fixturesBloc ?? getIt<FixturesBloc>();
    _rankingsBloc = widget.rankingsBloc ?? getIt<RankingsBloc>();
    _followingBloc = widget.followingBloc ?? getIt<FollowingBloc>();
    _profileDetailsBloc = widget._profileDetailsBloc ?? getIt<PlayerProfileDetailsBloc>();
    _liveCubit = widget.liveCubit ?? getIt<LiveCubit>();

    final injectedRouter = widget.router;
    if (injectedRouter != null) {
      _router = injectedRouter;
      _ownsRouter = false;
    } else {
      _router = AppRouter.createRouter(authBloc: _authBloc, splashBloc: getIt<SplashBloc>());
      _ownsRouter = true;
    }
  }

  @override
  void dispose() {
    if (_ownsRouter) {
      _router.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SettingsCubit>.value(value: _settingsCubit),
        BlocProvider<AuthBloc>.value(value: _authBloc),
        BlocProvider<DateSelectionBloc>.value(value: _dateSelectionBloc),
        BlocProvider<FixturesBloc>.value(value: _fixturesBloc),
        BlocProvider<RankingsBloc>.value(value: _rankingsBloc),
        BlocProvider<FollowingBloc>.value(value: _followingBloc),
        BlocProvider<PlayerProfileDetailsBloc>.value(value: _profileDetailsBloc),
        BlocProvider<LiveCubit>.value(value: _liveCubit),
      ],
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, settingsState) {
            return AuthFollowingListener(
              child: MaterialApp.router(
                debugShowCheckedModeBanner: false,
                title: 'Drop Volley',
                theme: AppTheme.light(),
                darkTheme: AppTheme.dark(),
                themeMode: settingsState.themeMode,
                routerConfig: _router,
                locale: settingsState.locale,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocale.supportedLocales,
              ),
            );
          },
        ),
      ),
    );
  }
}
