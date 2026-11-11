import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/player-profile/presentation/bottom_sheets/player_profile_bottomsheet.dart';
import 'package:flutter/material.dart';

abstract final class PlayerProfileSheet {
  static Future<void> show({required BuildContext context, required int playerId}) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: context.colors.background,
      showDragHandle: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg))),
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.8),
      builder: (context) {
        return PlayerProfileBottomsheet(playerId: playerId);
      },
    );
  }
}
