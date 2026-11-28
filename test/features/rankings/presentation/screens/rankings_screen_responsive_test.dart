import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';
import 'package:drop_volley/features/rankings/presentation/bloc/rankings_bloc.dart';
import 'package:drop_volley/features/rankings/presentation/screens/rankings_screen.dart';
import 'package:drop_volley/features/rankings/presentation/widgets/rank_tile.dart';
import 'package:drop_volley/features/rankings/presentation/widgets/ranking_screen_shimmer.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockRankingsBloc extends MockBloc<RankingsEvent, RankingsState> implements RankingsBloc {}

void main() {
  late MockRankingsBloc mockRankingsBloc;

  const testRanking = RankingsEntity(
    playerId: 101,
    playerName: 'Jannik Sinner',
    playerRank: 1,
    country: 'Italy',
    points: '11830',
    league: 'ATP',
    movement: RankMovement.up,
  );

  setUp(() {
    mockRankingsBloc = MockRankingsBloc();
    when(
      () => mockRankingsBloc.state,
    ).thenReturn(const RankingsFetched(rankings: [testRanking], selectedEventType: EventType.atp));
  });

  Widget buildTestWidget({required Size screenSize, required Widget child}) {
    return MediaQuery(
      data: MediaQueryData(size: screenSize),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        child: BlocProvider<RankingsBloc>.value(
          value: mockRankingsBloc,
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

  group('RankingsScreen responsive behavior', () {
    testWidgets('renders on phone with phone layout', (tester) async {
      const phoneSize = Size(393, 852);
      tester.view.physicalSize = phoneSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: phoneSize, child: const RankingsScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Rankings'), findsOneWidget);
      expect(find.text('ATP'), findsOneWidget);
      expect(find.text('WTA'), findsOneWidget);
      expect(find.text('Jannik Sinner'), findsOneWidget);
    });

    testWidgets('renders on tablet with unscaled itemExtent and controls', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const RankingsScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Rankings'), findsOneWidget);
      expect(find.text('ATP'), findsOneWidget);
      expect(find.text('WTA'), findsOneWidget);
      expect(find.text('Jannik Sinner'), findsOneWidget);

      final listView = tester.widget<ListView>(find.byType(ListView));
      expect(listView.itemExtent, AppSpacing.s72.unscaled);
    });
  });

  group('RankTile responsive behavior', () {
    testWidgets('renders properly on tablet size', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: const Scaffold(body: RankTile(rank: testRanking)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('1'), findsOneWidget);
      expect(find.text('Jannik Sinner'), findsOneWidget);
      expect(find.text('11830'), findsOneWidget);
    });
  });

  group('RankingScreenShimmer responsive behavior', () {
    testWidgets('renders shimmer on tablet with unscaled layout', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: const Scaffold(body: RankingScreenShimmer()),
        ),
      );
      await tester.pump();

      expect(find.byType(RankingScreenShimmer), findsOneWidget);
    });
  });
}
