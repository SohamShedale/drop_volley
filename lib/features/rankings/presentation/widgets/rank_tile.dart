import 'dart:async';

import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/dynamic_country_flag.dart';
import 'package:drop_volley/features/player-profile/presentation/bottom_sheets/player_profile_sheet_helper.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';
import 'package:material_ui/material_ui.dart';

class RankTile extends StatelessWidget {
  const RankTile({super.key, required this.rank});

  final RankingsEntity rank;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    final iconSize = isTablet ? AppSpacing.md.unscaled : AppSpacing.md;

    final movementIcon = (rank.movement == RankMovement.up)
        ? Icon(AppIcons.arrowUpward, color: colors.primary, size: iconSize)
        : (rank.movement == RankMovement.down)
        ? Icon(AppIcons.arrowDownWard, color: colors.statusError, size: iconSize)
        : Icon(AppIcons.remove, color: colors.contentMuted, size: iconSize);

    return RepaintBoundary(
      child: GestureDetector(
        onTap: () {
          unawaited(PlayerProfileSheet.show(context: context, playerId: rank.playerId));
        },
        child: Container(
          margin: EdgeInsets.symmetric(vertical: isTablet ? AppSpacing.xs.unscaled : AppSpacing.s10),
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
            vertical: isTablet ? AppSpacing.s10.unscaled : AppSpacing.s12,
          ),
          decoration: BoxDecoration(
            color: colors.surfaceDefault,
            border: Border.all(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
            borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Row(
                  spacing: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12,
                  children: [
                    Text(
                      rank.playerRank.toString(),
                      style: AppFontStyle.scoreNumeric.copyWith(
                        color: colors.contentMuted,
                        fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                      ),
                    ),
                    DynamicCountryFlag(countryName: rank.country),
                    Expanded(
                      child: Text(
                        rank.playerName,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: AppFontStyle.bodySmall.copyWith(
                          color: colors.contentPrimary,
                          fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                spacing: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12,
                children: [
                  Text(
                    rank.points,
                    style: AppFontStyle.bodySmall.copyWith(
                      color: colors.contentPrimary,
                      fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(color: colors.surfaceElevated, shape: BoxShape.circle),
                    child: movementIcon,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
