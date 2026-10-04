import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:flutter/material.dart';

class MatchInfo extends StatelessWidget {
  const MatchInfo({super.key, required this.tournamentName, required this.tournamentType, required this.matchEntity});

  final MatchEntity matchEntity;
  final String tournamentName;
  final String tournamentType;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    return SingleChildScrollView(
      key: WidgetKeys.matchInfoTab,
      padding: EdgeInsets.all(AppSpacing.md),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14, vertical: AppSpacing.s10),
        decoration: BoxDecoration(
          color: colors.surfaceDefault,
          border: Border.all(color: colors.borderSubtle, width: 2),
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Column(
          spacing: AppSpacing.s10,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              locale.tournamentAndEventDataLabel,
              style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
            ),

            SizedBox(height: AppSpacing.s10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(locale.tournament, style: AppFontStyle.labelSmall.copyWith(color: colors.contentMuted)),
                Text(tournamentName, style: AppFontStyle.labelMedium.copyWith(color: colors.contentPrimary)),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(locale.tournamentType, style: AppFontStyle.labelSmall.copyWith(color: colors.contentMuted)),
                Text(tournamentType, style: AppFontStyle.labelMedium.copyWith(color: colors.contentPrimary)),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(locale.round, style: AppFontStyle.labelSmall.copyWith(color: colors.contentMuted)),
                Text(
                  matchEntity.tournamentRound ?? '',
                  style: AppFontStyle.labelMedium.copyWith(color: colors.contentPrimary),
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(locale.eventDateAndTime, style: AppFontStyle.labelSmall.copyWith(color: colors.contentMuted)),
                if (matchEntity.isScheduled)
                  Text(
                    '${matchEntity.scheduledDate}, ${matchEntity.scheduledTime?.to12HourFormat() ?? ''}',
                    style: AppFontStyle.labelMedium.copyWith(color: colors.contentPrimary),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
