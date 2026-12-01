import 'package:drop_volley/app/app.dart';
import 'package:drop_volley/app/router/app_router.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:drop_volley/features/guide/prsentation/bloc/guide_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/date_filter/date_selection_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/fixtures/fixtures_bloc.dart';
import 'package:drop_volley/features/matches/presentation/cubit/live_cubit.dart';
import 'package:drop_volley/features/rankings/presentation/bloc/rankings_bloc.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> pumpApp(
  WidgetTester tester, {
  required AuthBloc authBloc,
  required SplashBloc splashBloc,
  required SettingsCubit settingsCubit,
  DateSelectionBloc? dateSelectionBloc,
  FixturesBloc? fixturesBloc,
  RankingsBloc? rankingsBloc,
  FollowingBloc? followingBloc,
  GuideBloc? guideBloc,
  LiveCubit? liveCubit,
}) async {
  await tester.pumpWidget(
    App(
      authBloc: authBloc,
      settingsCubit: settingsCubit,
      dateSelectionBloc: dateSelectionBloc,
      fixturesBloc: fixturesBloc,
      rankingsBloc: rankingsBloc,
      followingBloc: followingBloc,
      guideBloc: guideBloc,
      liveCubit: liveCubit,
      router: AppRouter.createRouter(authBloc: authBloc, splashBloc: splashBloc),
    ),
  );

  await tester.pumpAndSettle();
}
