import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/statistics_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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

    final bottomSafeArea = MediaQuery.of(context).padding.bottom;
    final bottomNavHeight = AppSpacing.s72;

    if (statRows.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Center(
          child: Text(locale.noStatistics, style: AppFontStyle.captionLarge.copyWith(color: colors.contentMuted)),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final estimatedContentHeight = 70.w + (statRows.length * 44.w);
        final isShortContent = estimatedContentHeight < constraints.maxHeight;

        final bottomPadding = isShortContent ? AppSpacing.md : AppSpacing.md + bottomSafeArea + bottomNavHeight;

        return SingleChildScrollView(
          key: WidgetKeys.matchOverviewTab,
          padding: EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, bottomPadding),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14, vertical: AppSpacing.s10),
              decoration: BoxDecoration(
                color: colors.surfaceDefault,
                border: Border.all(color: colors.borderSubtle, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    locale.matchStatisticsLabel,
                    style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
                  ),

                  SizedBox(height: AppSpacing.s20),

                  ...statRows.map(
                    (row) => Padding(
                      padding: EdgeInsets.symmetric(vertical: AppSpacing.s10),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              row.playerAValue,
                              textAlign: TextAlign.left,
                              style: AppFontStyle.scoreNumeric.copyWith(color: colors.contentSecondary),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              row.label,
                              textAlign: TextAlign.center,
                              style: AppFontStyle.captionCaps.copyWith(color: colors.contentMuted),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              row.playerBValue,
                              textAlign: TextAlign.right,
                              style: AppFontStyle.scoreNumeric.copyWith(color: colors.contentSecondary),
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
