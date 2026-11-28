import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/statistics_entity.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

typedef MatchStatRow = ({String label, String playerAValue, String playerBValue});

class MatchOverview extends StatelessWidget {
  const MatchOverview({super.key, required this.matchEntity});

  final MatchEntity matchEntity;

  List<MatchStatRow> _groupStatistics(MatchEntity match) {
    final playerAId = match.playerA.playerId;
    final playerBId = match.playerB.playerId;

    final statNames = match.statistics.map((s) => s.name).toSet();

    return statNames.map((name) {
      final playerAStat = match.statistics.cast<StatisticsEntity?>().firstWhere(
        (s) => s?.name == name && s?.playerId == playerAId,
        orElse: () => null,
      );

      final playerBStat = match.statistics.cast<StatisticsEntity?>().firstWhere(
        (s) => s?.name == name && s?.playerId == playerBId,
        orElse: () => null,
      );

      return (
        label: name,
        playerAValue: playerAStat?.value?.toString() ?? '-',
        playerBValue: playerBStat?.value?.toString() ?? '-',
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final statRows = _groupStatistics(matchEntity);
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    final bottomSafeArea = MediaQuery.of(context).padding.bottom;
    final bottomNavHeight = isTablet ? AppSpacing.s76.unscaled : AppSpacing.s72;

    if (statRows.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
        child: Center(
          child: Text(
            locale.noStatistics,
            style: AppFontStyle.captionLarge.copyWith(
              color: colors.contentMuted,
              fontSize: isTablet ? AppSpacing.s12.unscaled : null,
            ),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final estimatedContentHeight = isTablet
            ? (AppSpacing.s70.unscaled + (statRows.length * AppSpacing.s44.unscaled))
            : (70.w + (statRows.length * 44.w));
        final isShortContent = estimatedContentHeight < constraints.maxHeight;

        final bottomPadding = isShortContent
            ? (isTablet ? AppSpacing.md.unscaled : AppSpacing.md)
            : (isTablet ? AppSpacing.md.unscaled : AppSpacing.md) + bottomSafeArea + bottomNavHeight;

        return SingleChildScrollView(
          key: WidgetKeys.matchOverviewTab,
          padding: EdgeInsets.fromLTRB(
            isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
            isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
            isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
            bottomPadding,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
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
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    locale.matchStatisticsLabel,
                    style: AppFontStyle.bodyMedium.copyWith(
                      color: colors.contentPrimary,
                      fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                    ),
                  ),

                  SizedBox(height: isTablet ? AppSpacing.s20.unscaled : AppSpacing.s20),

                  ...statRows.map(
                    (row) => Padding(
                      padding: EdgeInsets.symmetric(vertical: isTablet ? AppSpacing.s10.unscaled : AppSpacing.s10),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              row.playerAValue,
                              textAlign: TextAlign.left,
                              style: AppFontStyle.scoreNumeric.copyWith(
                                color: colors.contentSecondary,
                                fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              row.label,
                              textAlign: TextAlign.center,
                              style: AppFontStyle.captionCaps.copyWith(
                                color: colors.contentMuted,
                                fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              row.playerBValue,
                              textAlign: TextAlign.right,
                              style: AppFontStyle.scoreNumeric.copyWith(
                                color: colors.contentSecondary,
                                fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
