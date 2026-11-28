import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/player-profile/presentation/bottom_sheets/player_profile_bottomsheet.dart';
import 'package:material_ui/material_ui.dart';

abstract final class PlayerProfileSheet {
  static Future<void> show({required BuildContext context, required int playerId}) {
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: context.colors.background,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg)),
      ),
      constraints: BoxConstraints(
        maxWidth: isTablet ? AppSpacing.s600.unscaled : double.infinity,
        maxHeight: MediaQuery.sizeOf(context).height * (isTablet ? 0.85 : 0.8),
      ),
      builder: (context) {
        return PlayerProfileBottomsheet(playerId: playerId);
      },
    );
  }
}
