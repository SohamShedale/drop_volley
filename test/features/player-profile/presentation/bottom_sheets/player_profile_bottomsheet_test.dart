import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_profile_entity.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/player_profile_shimmer.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/profile_details.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  const testPlayer = PlayerProfileEntity(id: 1, fullName: 'Jannik Sinner', country: 'Italy', birthDate: '2001-08-16');

  group('PlayerProfileBottomsheet Layout', () {
    testWidgets('ProfileDetails uses symmetrical padding and no excessive s80 bottom padding', (tester) async {
      await tester.pumpWidget(const Scaffold(body: ProfileDetails(player: testPlayer)).pumpApp());

      final tabBarViewFinder = find.byType(TabBarView);
      expect(tabBarViewFinder, findsOneWidget);

      final paddingWidget = tester.widget<Padding>(
        find.ancestor(of: tabBarViewFinder, matching: find.byType(Padding)).first,
      );

      // Verify padding is symmetrical and uses AppSpacing.sm, not the old AppSpacing.s80
      final padding = paddingWidget.padding as EdgeInsets;
      expect(padding.bottom, AppSpacing.sm);
      expect(padding.top, AppSpacing.sm);
      expect(padding.left, AppSpacing.sm);
      expect(padding.right, AppSpacing.sm);
    });

    testWidgets('PlayerProfileShimmer uses symmetrical padding and no excessive s80 bottom padding', (tester) async {
      await tester.pumpWidget(const Scaffold(body: PlayerProfileShimmer()).pumpApp());

      final gridFinder = find.byType(GridView);
      expect(gridFinder, findsOneWidget);

      final paddingWidget = tester.widget<Padding>(find.ancestor(of: gridFinder, matching: find.byType(Padding)).first);

      final padding = paddingWidget.padding as EdgeInsets;
      expect(padding.bottom, AppSpacing.sm);
      expect(padding.top, AppSpacing.sm);
      expect(padding.left, AppSpacing.sm);
      expect(padding.right, AppSpacing.sm);
    });
  });
}
