import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:material_ui/material_ui.dart';

class MatchInfo extends StatelessWidget {
  const MatchInfo({super.key, required this.tournamentName, required this.tournamentType, required this.matchEntity});

  final MatchEntity matchEntity;
  final String tournamentName;
  final String tournamentType;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return SingleChildScrollView(
      key: WidgetKeys.matchInfoTab,
      padding: EdgeInsets.all(isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.s14,
          vertical: isTablet ? AppSpacing.md.unscaled : AppSpacing.s10,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceDefault,
          border: Border.all(color: colors.borderSubtle, width: isTablet ? AppSpacing.xxs.unscaled : 2),
          borderRadius: BorderRadius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg),
        ),
        child: Column(
          spacing: isTablet ? AppSpacing.s10.unscaled : AppSpacing.s10,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              locale.tournamentAndEventDataLabel,
              style: AppFontStyle.bodyMedium.copyWith(
                color: colors.contentPrimary,
                fontSize: isTablet ? AppSpacing.s14.unscaled : null,
              ),
            ),

            SizedBox(height: isTablet ? AppSpacing.s10.unscaled : AppSpacing.s10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  locale.tournament,
                  style: AppFontStyle.labelSmall.copyWith(
                    color: colors.contentMuted,
                    fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                  ),
                ),
                Text(
                  tournamentName,
                  style: AppFontStyle.labelMedium.copyWith(
                    color: colors.contentPrimary,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  locale.tournamentType,
                  style: AppFontStyle.labelSmall.copyWith(
                    color: colors.contentMuted,
                    fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                  ),
                ),
                Text(
                  tournamentType,
                  style: AppFontStyle.labelMedium.copyWith(
                    color: colors.contentPrimary,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  locale.round,
                  style: AppFontStyle.labelSmall.copyWith(
                    color: colors.contentMuted,
                    fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                  ),
                ),
                Text(
                  matchEntity.tournamentRound ?? '',
                  style: AppFontStyle.labelMedium.copyWith(
                    color: colors.contentPrimary,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  locale.eventDateAndTime,
                  style: AppFontStyle.labelSmall.copyWith(
                    color: colors.contentMuted,
                    fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                  ),
                ),
                if (matchEntity.isScheduled)
                  Text(
                    '${matchEntity.scheduledDate}, ${matchEntity.scheduledTime?.to12HourFormat() ?? ''}',
                    style: AppFontStyle.labelMedium.copyWith(
                      color: colors.contentPrimary,
                      fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
