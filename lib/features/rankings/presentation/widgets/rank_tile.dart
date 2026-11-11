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
import 'package:flutter/material.dart';

class RankTile extends StatelessWidget {
  const RankTile({super.key, required this.rank});

  final RankingsEntity rank;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final movementIcon = (rank.movement == RankMovement.up)
        ? Icon(AppIcons.arrowUpward, color: colors.primary, size: AppSpacing.md)
        : (rank.movement == RankMovement.down)
        ? Icon(AppIcons.arrowDownWard, color: colors.statusError, size: AppSpacing.md)
        : Icon(AppIcons.remove, color: colors.contentMuted, size: AppSpacing.md);

    return RepaintBoundary(
      child: GestureDetector(
        onTap: () {
          unawaited(PlayerProfileSheet.show(context: context, playerId: rank.playerId));
        },
        child: Container(
          margin: EdgeInsets.symmetric(vertical: AppSpacing.s10),
          padding: EdgeInsets.all(AppSpacing.s12),
          decoration: BoxDecoration(
            color: colors.surfaceDefault,
            border: Border.all(color: colors.borderSubtle, width: 2),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Row(
                  spacing: AppSpacing.s12,
                  children: [
                    Text(
                      rank.playerRank.toString(),
                      style: AppFontStyle.scoreNumeric.copyWith(color: colors.contentMuted),
                    ),
                    DynamicCountryFlag(countryName: rank.country),
                    Expanded(
                      child: Text(
                        rank.playerName,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: AppFontStyle.bodySmall.copyWith(color: colors.contentPrimary),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                spacing: AppSpacing.s12,
                children: [
                  Text(rank.points, style: AppFontStyle.bodySmall.copyWith(color: colors.contentPrimary)),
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
