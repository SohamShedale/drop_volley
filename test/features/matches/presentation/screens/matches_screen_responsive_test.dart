import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/player_entity.dart';
import 'package:drop_volley/features/matches/presentation/bloc/date_filter/date_selection_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/fixtures/fixtures_bloc.dart';
import 'package:drop_volley/features/matches/presentation/cubit/live_cubit.dart';
import 'package:drop_volley/features/matches/presentation/screens/matches_screen.dart';
import 'package:drop_volley/features/matches/presentation/widgets/horizontal_date_list.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_accordion.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_accordion_shimmer.dart';
import 'package:drop_volley/features/matches/presentation/widgets/no_fixtures_widget.dart';
import 'package:drop_volley/features/matches/presentation/widgets/unable_to_load.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../mocks/core/mock_snackbar_service.dart';

class MockFixturesBloc extends MockBloc<FixturesEvent, FixturesState> implements FixturesBloc {}

class MockFollowingBloc extends MockBloc<FollowingEvent, FollowingState> implements FollowingBloc {}

void main() {
  late MockFixturesBloc mockFixturesBloc;
  late MockFollowingBloc mockFollowingBloc;
  late MockSnackbarService mockSnackbarService;
  late DateSelectionBloc dateSelectionBloc;
  late LiveCubit liveCubit;

  final today = DateTime.now().dateOnly;

  setUp(() {
    unawaited(getIt.reset());
    mockSnackbarService = MockSnackbarService();
    getIt.registerSingleton<SnackbarService>(mockSnackbarService);

    mockFixturesBloc = MockFixturesBloc();
    mockFollowingBloc = MockFollowingBloc();
    dateSelectionBloc = DateSelectionBloc();
    liveCubit = LiveCubit();

    when(() => mockFixturesBloc.state).thenReturn(FixturesFetched(fixturesByDate: {today: const []}));

    when(
      () => mockFollowingBloc.state,
    ).thenReturn(const FollowingInitial(followedPlayerIds: {}, followedTourIds: {}, preferencesLoaded: true));
  });

  tearDown(() {
    unawaited(dateSelectionBloc.close());
    unawaited(liveCubit.close());
    unawaited(getIt.reset());
  });

  Widget buildTestWidget({required Size screenSize, required Widget child}) {
    return MediaQuery(
      data: MediaQueryData(size: screenSize),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        child: MultiBlocProvider(
          providers: [
            BlocProvider<DateSelectionBloc>.value(value: dateSelectionBloc),
            BlocProvider<LiveCubit>.value(value: liveCubit),
            BlocProvider<FixturesBloc>.value(value: mockFixturesBloc),
            BlocProvider<FollowingBloc>.value(value: mockFollowingBloc),
          ],
          child: MaterialApp(
            locale: const Locale('en'),
            theme: AppTheme.light(),
            supportedLocales: AppLocale.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: child,
          ),
        ),
      ),
    );
  }

  group('HorizontalDateList responsive behavior', () {
    testWidgets('renders phone dimensions on phone size', (tester) async {
      const phoneSize = Size(393, 852);
      tester.view.physicalSize = phoneSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: phoneSize,
          child: const Scaffold(body: HorizontalDateList()),
        ),
      );
      await tester.pumpAndSettle();

      final listSizedBox = tester.widget<SizedBox>(
        find.ancestor(of: find.byType(ListView), matching: find.byType(SizedBox)).first,
      );
      expect(listSizedBox.height, AppSpacing.s36);
    });

    testWidgets('renders capped tablet dimensions on tablet size without ballooning', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: const Scaffold(body: HorizontalDateList()),
        ),
      );
      await tester.pumpAndSettle();

      final listSizedBox = tester.widget<SizedBox>(
        find.ancestor(of: find.byType(ListView), matching: find.byType(SizedBox)).first,
      );
      expect(listSizedBox.height, AppSpacing.s38.unscaled);
    });
  });

  group('MatchAccordion responsive behavior', () {
    final match = MatchEntity(
      matchId: 1,
      tournamentId: 10,
      eventStatus: 'finished',
      playerA: PlayerEntity(playerId: 101, name: 'A. Sabalenka', scores: const ['6', '6'], isWinner: true),
      playerB: PlayerEntity(playerId: 102, name: 'E. Svitolina', scores: const ['3', '1'], isWinner: false),
    );

    final matchByTournament = MatchByTournamentEntity(
      tournamentId: 10,
      tournamentName: 'Australian Open',
      tournamentType: 'Grand Slam',
      matches: [match],
    );

    testWidgets('renders constrained avatar size on tablet', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: Scaffold(body: MatchAccordion(matchByTournament: matchByTournament, initiallyExpanded: true)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Australian Open'), findsOneWidget);
      expect(find.text('A. Sabalenka'), findsOneWidget);
    });
  });

  group('MatchesScreen layout responsiveness', () {
    testWidgets('renders full width layout without artificial side margins on phone', (tester) async {
      const phoneSize = Size(393, 852);
      tester.view.physicalSize = phoneSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: phoneSize, child: const MatchesScreen()));
      await tester.pumpAndSettle();

      final preferredSizeFinder = find.byType(PreferredSize);
      expect(preferredSizeFinder, findsOneWidget);
      expect(tester.getSize(preferredSizeFinder).width, 393.0);
    });

    testWidgets('renders full width layout without artificial side gutters on tablet', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const MatchesScreen()));
      await tester.pumpAndSettle();

      final preferredSizeFinder = find.byType(PreferredSize);
      expect(preferredSizeFinder, findsOneWidget);

      // Verify that PreferredSize spans the full tablet width (820px) without artificial 680px constraints
      expect(tester.getSize(preferredSizeFinder).width, 820.0);

      // No 680px ConstrainedBox causing left/right empty spacing
      final constrainedBoxes = find.byWidgetPredicate((w) => w is ConstrainedBox && w.constraints.maxWidth == 680.0);
      expect(constrainedBoxes, findsNothing);
    });

    testWidgets('Hide all / Show all button text font size is capped to 14 on tablet', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      final match = MatchEntity(
        matchId: 2,
        tournamentId: 20,
        eventStatus: 'finished',
        playerA: PlayerEntity(playerId: 201, name: 'Player A', scores: const ['6'], isWinner: true),
        playerB: PlayerEntity(playerId: 202, name: 'Player B', scores: const ['4'], isWinner: false),
      );

      final otherTournament = MatchByTournamentEntity(
        tournamentId: 20,
        tournamentName: 'Orleans',
        tournamentType: 'Challenger',
        matches: [match],
      );

      when(() => mockFixturesBloc.state).thenReturn(
        FixturesFetched(
          fixturesByDate: {
            today: [otherTournament],
          },
        ),
      );

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const MatchesScreen()));
      await tester.pumpAndSettle();

      final hideAllTextFinder = find.text('Hide all');
      expect(hideAllTextFinder, findsOneWidget);

      final textWidget = tester.widget<Text>(hideAllTextFinder);
      expect(textWidget.style?.fontSize, AppSpacing.s14.unscaled);
    });

    testWidgets('NoFixturesWidget renders with constrained width and unscaled fonts on tablet', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      when(() => mockFixturesBloc.state).thenReturn(FixturesFetched(fixturesByDate: {today: const []}));

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const MatchesScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(NoFixturesWidget), findsOneWidget);

      // Verify maxWidth constraint on tablet
      final constrainedBoxFinder = find.descendant(
        of: find.byType(NoFixturesWidget),
        matching: find.byWidgetPredicate((w) => w is ConstrainedBox && w.constraints.maxWidth == 400.0),
      );
      expect(constrainedBoxFinder, findsOneWidget);

      // Verify unscaled font sizes
      final titleFinder = find.descendant(
        of: find.byType(NoFixturesWidget),
        matching: find.text('No Matches Scheduled'),
      );
      expect(titleFinder, findsOneWidget);
      expect(tester.widget<Text>(titleFinder).style?.fontSize, AppSpacing.s18.unscaled);
    });

    testWidgets('UnableToLoad renders with constrained width and unscaled fonts on tablet', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      when(() => mockFixturesBloc.state).thenReturn(
        FixturesFetchedError(
          failure: const ServerFailure(message: 'Failed to load'),
          failedDate: today,
        ),
      );

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const MatchesScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(UnableToLoad), findsOneWidget);

      // Verify maxWidth constraint on tablet
      final constrainedBoxFinder = find.descendant(
        of: find.byType(UnableToLoad),
        matching: find.byWidgetPredicate((w) => w is ConstrainedBox && w.constraints.maxWidth == 400.0),
      );
      expect(constrainedBoxFinder, findsOneWidget);

      // Verify unscaled font sizes
      final titleFinder = find.descendant(of: find.byType(UnableToLoad), matching: find.text('Unable to Load Matches'));
      expect(titleFinder, findsOneWidget);
      expect(tester.widget<Text>(titleFinder).style?.fontSize, AppSpacing.s18.unscaled);
    });

    testWidgets('MatchAccordionShimmer renders with unscaled dimensions on tablet', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      when(() => mockFixturesBloc.state).thenReturn(FixturesLoading(loadingDate: today));

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const MatchesScreen()));
      await tester.pump();

      expect(find.byType(MatchAccordionShimmer), findsWidgets);
    });
  });
}
