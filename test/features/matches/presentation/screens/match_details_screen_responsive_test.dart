import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/player_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/point_by_point_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/points_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/statistics_entity.dart';
import 'package:drop_volley/features/matches/presentation/bloc/match_details/match_details_bloc.dart';
import 'package:drop_volley/features/matches/presentation/screens/match_details_screen.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_info.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_overview.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_points_tab.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_unavailable_view.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockMatchDetailsBloc extends MockBloc<MatchDetailsEvent, MatchDetailsState> implements MatchDetailsBloc {}

void main() {
  late MockMatchDetailsBloc mockMatchDetailsBloc;

  final testMatch = MatchEntity(
    matchId: 100,
    tournamentId: 10,
    eventStatus: 'finished',
    tournamentRound: 'Final',
    scheduledDate: '2026-01-28',
    scheduledTime: '14:30',
    playerA: PlayerEntity(playerId: 1, name: 'Aryna Sabalenka', scores: const ['6', '6'], isWinner: true),
    playerB: PlayerEntity(playerId: 2, name: 'Elina Svitolina', scores: const ['3', '1'], isWinner: false),
    statistics: const [
      StatisticsEntity(name: 'Aces', playerId: 1, value: '8', period: 'ALL', type: 'match'),
      StatisticsEntity(name: 'Aces', playerId: 2, value: '3', period: 'ALL', type: 'match'),
      StatisticsEntity(name: 'Double Faults', playerId: 1, value: '2', period: 'ALL', type: 'match'),
      StatisticsEntity(name: 'Double Faults', playerId: 2, value: '4', period: 'ALL', type: 'match'),
    ],
    pointByPoint: const [
      PointByPointEntity(
        setNumber: '1',
        gameNumber: '1',
        score: '40-15',
        points: [
          PointsEntity(pointNumber: '1', score: '15-0'),
          PointsEntity(pointNumber: '2', score: '30-0'),
          PointsEntity(pointNumber: '3', score: '30-15'),
          PointsEntity(pointNumber: '4', score: '40-15'),
        ],
      ),
    ],
  );

  setUp(() async {
    await getIt.reset();
    mockMatchDetailsBloc = MockMatchDetailsBloc();
    when(() => mockMatchDetailsBloc.state).thenReturn(MatchDetailsLoaded(testMatch));
    getIt.registerFactory<MatchDetailsBloc>(() => mockMatchDetailsBloc);
  });

  tearDown(() async {
    await getIt.reset();
  });

  Widget buildTestWidget({required Size screenSize, required Widget child}) {
    return MediaQuery(
      data: MediaQueryData(size: screenSize),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        child: MaterialApp(
          locale: const Locale('en'),
          theme: AppTheme.light(),
          supportedLocales: AppLocale.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: child,
        ),
      ),
    );
  }

  group('MatchDetailsScreen responsiveness', () {
    testWidgets('renders on phone with normal header and tabbar', (tester) async {
      const phoneSize = Size(393, 852);
      tester.view.physicalSize = phoneSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: phoneSize,
          child: MatchDetailsScreen(
            tournamentName: 'Australian Open',
            tournamentType: 'Grand Slam',
            matchEntity: testMatch,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Australian Open'), findsNWidgets(2));
      expect(find.text('Aryna Sabalenka'), findsNWidgets(2));
      expect(find.text('Elina Svitolina'), findsNWidgets(2));
    });

    testWidgets('renders on tablet with unscaled constraints and dimensions', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: MatchDetailsScreen(
            tournamentName: 'Australian Open',
            tournamentType: 'Grand Slam',
            matchEntity: testMatch,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Australian Open'), findsNWidgets(2));
      expect(find.text('Aryna Sabalenka'), findsNWidgets(2));
      expect(find.text('Elina Svitolina'), findsNWidgets(2));
    });
  });

  group('MatchInfo responsiveness', () {
    testWidgets('renders tournament information properly on phone and tablet', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: Scaffold(
            body: MatchInfo(tournamentName: 'Wimbledon', tournamentType: 'Grand Slam', matchEntity: testMatch),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(WidgetKeys.matchInfoTab), findsOneWidget);
      expect(find.text('Wimbledon'), findsOneWidget);
      expect(find.text('Grand Slam'), findsOneWidget);
      expect(find.text('Final'), findsOneWidget);
    });
  });

  group('MatchOverview responsiveness', () {
    testWidgets('renders statistics rows on tablet without overflow', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: Scaffold(body: MatchOverview(matchEntity: testMatch)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(WidgetKeys.matchOverviewTab), findsOneWidget);
      expect(find.text('Aces'), findsOneWidget);
      expect(find.text('Double Faults'), findsOneWidget);
      expect(find.text('8'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
    });
  });

  group('MatchPointsTab responsiveness', () {
    testWidgets('expands game points on tablet correctly', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: Scaffold(body: MatchPointsTab(matchEntity: testMatch)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(WidgetKeys.matchPointsTab), findsOneWidget);

      // Tap to expand
      await tester.tap(find.textContaining('1 · '));
      await tester.pumpAndSettle();

      expect(find.text('Point 1'), findsOneWidget);
      expect(find.text('15-0'), findsOneWidget);
    });
  });

  group('MatchUnavailableView responsiveness', () {
    testWidgets('renders constrained width on tablet', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const MatchUnavailableView()));
      await tester.pumpAndSettle();

      final constrainedBox = tester.widget<ConstrainedBox>(
        find.byWidgetPredicate((w) => w is ConstrainedBox && w.constraints.maxWidth == AppSpacing.s400.unscaled),
      );
      expect(constrainedBox.constraints.maxWidth, 400.0);
    });
  });
}
