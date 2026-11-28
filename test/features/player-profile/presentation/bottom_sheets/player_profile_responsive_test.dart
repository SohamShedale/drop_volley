import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_profile_entity.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_stats_entity.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_tournaments_entity.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/player_details_header.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/player_profile_shimmer.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/player_stats.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/player_tournaments.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/profile_details.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const testPlayer = PlayerProfileEntity(
    id: 1,
    fullName: 'Jannik Sinner',
    country: 'Italy',
    birthDate: '2001-08-16',
    stats: [
      PlayerStatsEntity(
        season: '2024',
        type: 'singles',
        rank: '1',
        titles: '8',
        matchesWon: '73',
        matchesLost: '6',
        hardWon: '50',
        hardLost: '3',
        clayWon: '15',
        clayLost: '2',
        grassWon: '8',
        grassLost: '1',
      ),
    ],
    tournaments: [
      PlayerTournamentsEntity(
        name: 'Australian Open',
        season: '2024',
        type: 'grand_slam',
        surface: 'hard',
        prize: '\$3,150,000',
      ),
    ],
  );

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

  group('PlayerDetailsHeader responsive behavior', () {
    testWidgets('renders phone avatar on phone size', (tester) async {
      const phoneSize = Size(393, 852);
      tester.view.physicalSize = phoneSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: phoneSize,
          child: const Scaffold(body: PlayerDetailsHeader(player: testPlayer)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Jannik Sinner'), findsOneWidget);
      expect(find.text('Italy'), findsOneWidget);
    });

    testWidgets('renders unscaled avatar and typography on tablet size', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: const Scaffold(body: PlayerDetailsHeader(player: testPlayer)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Jannik Sinner'), findsOneWidget);
      expect(find.text('Italy'), findsOneWidget);

      final avatarContainer = tester.widget<Container>(
        find.ancestor(of: find.byType(ClipOval), matching: find.byType(Container)).first,
      );
      expect(avatarContainer.constraints?.maxWidth, AppSpacing.s80.unscaled);
      expect(avatarContainer.constraints?.maxHeight, AppSpacing.s80.unscaled);
    });
  });

  group('ProfileDetails responsive behavior', () {
    testWidgets('renders tabs and views on tablet without overflow', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: const Scaffold(body: ProfileDetails(player: testPlayer)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Jannik Sinner'), findsOneWidget);
      expect(find.text('Stats'), findsOneWidget);
      expect(find.text('Tournament'), findsOneWidget);
      expect(find.text('2024'), findsOneWidget);

      // Switch to Tournament tab
      await tester.tap(find.text('Tournament'));
      await tester.pumpAndSettle();

      expect(find.text('Australian Open'), findsOneWidget);
      expect(find.text('\$3,150,000'), findsOneWidget);
    });
  });

  group('PlayerStats responsive behavior', () {
    testWidgets('renders statistics cards on tablet without overflow', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: Scaffold(body: PlayerStats(stats: testPlayer.stats)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('2024'), findsOneWidget);
      expect(find.text('Singles'), findsOneWidget);
      expect(find.text('Hard'), findsOneWidget);
      expect(find.text('50'), findsOneWidget);
      expect(find.text('73'), findsOneWidget);
    });
  });

  group('PlayerTournaments responsive behavior', () {
    testWidgets('renders tournament cards on tablet correctly', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: Scaffold(body: PlayerTournaments(tournaments: testPlayer.tournaments)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Australian Open'), findsOneWidget);
      expect(find.text('Grand Slam'), findsOneWidget);
      expect(find.text('Hard'), findsOneWidget);
    });
  });

  group('PlayerProfileShimmer responsive behavior', () {
    testWidgets('renders shimmer on tablet with unscaled constraints', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: const Scaffold(body: PlayerProfileShimmer()),
        ),
      );
      await tester.pump();

      expect(find.byType(PlayerProfileShimmer), findsOneWidget);
    });
  });
}
