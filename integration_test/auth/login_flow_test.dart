import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/settings/settings_state.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:drop_volley/features/guide/prsentation/bloc/guide_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/date_filter/date_selection_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/fixtures/fixtures_bloc.dart';
import 'package:drop_volley/features/matches/presentation/cubit/live_cubit.dart';
import 'package:drop_volley/features/rankings/presentation/bloc/rankings_bloc.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../test/helpers/test_data.dart';
import '../../test/mocks/auth/mock_auth_bloc.dart';
import '../../test/mocks/auth/mock_settings_cubit.dart';
import '../../test/mocks/auth/mock_splash_bloc.dart';
import '../helpers/pump_app.dart';

class _MockFixturesBloc extends MockBloc<FixturesEvent, FixturesState> implements FixturesBloc {}

class _MockRankingsBloc extends MockBloc<RankingsEvent, RankingsState> implements RankingsBloc {}

class _MockFollowingBloc extends MockBloc<FollowingEvent, FollowingState> implements FollowingBloc {}

class _MockGuideBloc extends MockBloc<GuideEvent, GuideState> implements GuideBloc {}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late MockSplashBloc splashBloc;
  late MockAuthBloc authBloc;
  late MockSettingsCubit settingsCubit;
  late DateSelectionBloc dateSelectionBloc;
  late _MockFixturesBloc fixturesBloc;
  late _MockRankingsBloc rankingsBloc;
  late _MockFollowingBloc followingBloc;
  late _MockGuideBloc guideBloc;
  late LiveCubit liveCubit;

  final today = DateTime.now().dateOnly;

  setUp(() {
    splashBloc = MockSplashBloc();
    authBloc = MockAuthBloc();
    settingsCubit = MockSettingsCubit();
    dateSelectionBloc = DateSelectionBloc();
    fixturesBloc = _MockFixturesBloc();
    rankingsBloc = _MockRankingsBloc();
    followingBloc = _MockFollowingBloc();
    guideBloc = _MockGuideBloc();
    liveCubit = LiveCubit();

    when(() => authBloc.state).thenReturn(const AuthInitial());
    when(() => splashBloc.state).thenReturn(const SplashComplete());
    when(() => settingsCubit.state).thenReturn(const SettingsState(themeMode: ThemeMode.dark, locale: Locale('en')));
    when(() => fixturesBloc.state).thenReturn(FixturesFetched(fixturesByDate: {today: const []}));
    when(() => rankingsBloc.state).thenReturn(const RankingsInitial());
    when(
      () => followingBloc.state,
    ).thenReturn(const FollowingInitial(followedPlayerIds: {}, followedTourIds: {}, preferencesLoaded: true));
    when(() => guideBloc.state).thenReturn(GuideInitial());

    whenListen(authBloc, const Stream<AuthState>.empty(), initialState: const AuthInitial());
    whenListen(splashBloc, const Stream<SplashState>.empty(), initialState: const SplashComplete());
    whenListen(
      settingsCubit,
      const Stream<SettingsState>.empty(),
      initialState: const SettingsState(themeMode: ThemeMode.dark, locale: Locale('en')),
    );
  });

  tearDown(() {
    unawaited(dateSelectionBloc.close());
    unawaited(liveCubit.close());
  });

  group('Authentication Flow', () {
    testWidgets('shows login screen when user is unauthenticated', (tester) async {
      await pumpApp(
        tester,
        authBloc: authBloc,
        splashBloc: splashBloc,
        settingsCubit: settingsCubit,
        dateSelectionBloc: dateSelectionBloc,
        fixturesBloc: fixturesBloc,
        rankingsBloc: rankingsBloc,
        followingBloc: followingBloc,
        guideBloc: guideBloc,
        liveCubit: liveCubit,
      );

      expect(find.byKey(WidgetKeys.loginLogo), findsOneWidget);
    });

    testWidgets('redirect authenticated user to matches screen', (tester) async {
      // Arrange
      when(() => authBloc.state).thenReturn(AuthAuthenticated(TestData.user));

      whenListen(
        authBloc,
        Stream<AuthState>.value(AuthAuthenticated(TestData.user)),
        initialState: AuthAuthenticated(TestData.user),
      );

      await pumpApp(
        tester,
        authBloc: authBloc,
        splashBloc: splashBloc,
        settingsCubit: settingsCubit,
        dateSelectionBloc: dateSelectionBloc,
        fixturesBloc: fixturesBloc,
        rankingsBloc: rankingsBloc,
        followingBloc: followingBloc,
        guideBloc: guideBloc,
        liveCubit: liveCubit,
      );

      // Assert
      expect(find.byKey(WidgetKeys.matchesScreen), findsOneWidget);
      expect(find.text('Matches'), findsOneWidget);
    });
  });
}
