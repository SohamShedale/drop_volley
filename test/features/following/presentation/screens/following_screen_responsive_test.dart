import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:drop_volley/features/following/presentation/screens/following_screen.dart';
import 'package:drop_volley/features/following/presentation/widgets/grid_shimmer.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockFollowingBloc extends MockBloc<FollowingEvent, FollowingState> implements FollowingBloc {}

void main() {
  late MockFollowingBloc mockFollowingBloc;

  const testPlayer = RankingsEntity(
    playerId: 101,
    playerName: 'Carlos Alcaraz',
    playerRank: 2,
    country: 'Spain',
    points: '8500',
    league: 'ATP',
    movement: RankMovement.same,
  );

  const testTour = TournamentEntity(
    tournamentKey: 1,
    tournamentName: 'Roland Garros',
    eventKey: 1,
    eventType: 'Grand Slam',
    tournamentSurface: 'Clay',
  );

  setUp(() {
    mockFollowingBloc = MockFollowingBloc();
  });

  Widget buildTestWidget({required Size screenSize, required Widget child}) {
    return MediaQuery(
      data: MediaQueryData(size: screenSize),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        child: BlocProvider<FollowingBloc>.value(
          value: mockFollowingBloc,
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

  group('FollowingScreen responsive behavior - Players Tab', () {
    testWidgets('renders 2 columns on phone', (tester) async {
      when(() => mockFollowingBloc.state).thenReturn(
        const FetchedPlayers(
          players: [testPlayer],
          followedPlayerIds: {101},
          followedTourIds: {},
          preferencesLoaded: true,
          selectedFollowingType: FollowingType.players,
        ),
      );

      const phoneSize = Size(393, 852);
      tester.view.physicalSize = phoneSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: phoneSize, child: const FollowingScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Following'), findsWidgets);
      expect(find.text('Carlos Alcaraz'), findsOneWidget);

      final gridView = tester.widget<GridView>(find.byType(GridView));
      final delegate = gridView.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
      expect(delegate.crossAxisCount, 2);
    });

    testWidgets('renders 4 columns on tablet', (tester) async {
      when(() => mockFollowingBloc.state).thenReturn(
        const FetchedPlayers(
          players: [testPlayer],
          followedPlayerIds: {101},
          followedTourIds: {},
          preferencesLoaded: true,
          selectedFollowingType: FollowingType.players,
        ),
      );

      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const FollowingScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Following'), findsWidgets);
      expect(find.text('Carlos Alcaraz'), findsOneWidget);

      final gridView = tester.widget<GridView>(find.byType(GridView));
      final delegate = gridView.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
      expect(delegate.crossAxisCount, 4);
    });
  });

  group('FollowingScreen responsive behavior - Tours Tab', () {
    testWidgets('renders 4 columns on tablet for tournaments', (tester) async {
      when(() => mockFollowingBloc.state).thenReturn(
        const FetchedTours(
          tours: [testTour],
          followedTourIds: {1},
          followedPlayerIds: {},
          preferencesLoaded: true,
          tourImagePaths: {},
          tourImageUrls: {},
          selectedFollowingType: FollowingType.tours,
        ),
      );

      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const FollowingScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Following'), findsWidgets);
      expect(find.text('Roland Garros'), findsOneWidget);

      final gridView = tester.widget<GridView>(find.byType(GridView));
      final delegate = gridView.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
      expect(delegate.crossAxisCount, 4);
    });
  });

  group('GridShimmer responsive behavior', () {
    testWidgets('renders 4 columns on tablet in shimmer mode', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: Scaffold(
            body: Column(children: [GridShimmer(scrollController: ScrollController())]),
          ),
        ),
      );
      await tester.pump();

      final gridView = tester.widget<GridView>(find.byType(GridView));
      final delegate = gridView.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
      expect(delegate.crossAxisCount, 4);
    });
  });
}
