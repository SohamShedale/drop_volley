import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_font_size.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:material_ui/material_ui.dart';

class MatchPointsTab extends StatefulWidget {
  const MatchPointsTab({super.key, required this.matchEntity, this.isReversed = false});

  final MatchEntity matchEntity;
  final bool isReversed;

  @override
  State<MatchPointsTab> createState() => _MatchPointsTabState();
}

class _MatchPointsTabState extends State<MatchPointsTab> with TickerProviderStateMixin {
  final Set<int> _expandedSets = {};

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    if (widget.matchEntity.pointByPoint.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
        child: Center(
          child: Text(
            locale.dataNotAvailable,
            style: AppFontStyle.captionLarge.copyWith(
              color: colors.contentMuted,
              fontSize: isTablet ? AppSpacing.s12.unscaled : null,
            ),
          ),
        ),
      );
    }

    final pointsList = widget.isReversed
        ? widget.matchEntity.pointByPoint.reversed.toList()
        : widget.matchEntity.pointByPoint;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          key: WidgetKeys.matchPointsTab,
          padding: EdgeInsets.symmetric(horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: pointsList.length,
              itemBuilder: (context, index) {
                final tennisSet = pointsList[index];
                final isExpanded = _expandedSets.contains(index);

                final isLatestItem = widget.isReversed ? index == 0 : index == pointsList.length - 1;

                return Container(
                  margin: EdgeInsets.symmetric(vertical: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: colors.surfaceDefault,
                    border: Border.all(color: colors.borderSubtle, width: isTablet ? AppSpacing.xxs.unscaled : 2),
                    borderRadius: BorderRadius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg),
                  ),
                  child: Column(
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg),
                        onTap: () {
                          setState(() {
                            if (isExpanded) {
                              _expandedSets.remove(index);
                            } else {
                              _expandedSets.add(index);
                            }
                          });
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.s14,
                            vertical: isTablet ? AppSpacing.s10.unscaled : AppSpacing.s10,
                          ),
                          child: Row(
                            children: [
                              AnimatedRotation(
                                turns: isExpanded ? 0.5 : 0,
                                duration: const Duration(milliseconds: 200),
                                child: Icon(
                                  AppIcons.chevronDownRounded,
                                  color: colors.contentMuted,
                                  size: isTablet ? AppSpacing.s20.unscaled : null,
                                ),
                              ),
                              SizedBox(width: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
                              Expanded(
                                child: Wrap(
                                  spacing: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      '${tennisSet.setNumber ?? ''} · '
                                      '${locale.game} '
                                      '${tennisSet.gameNumber ?? ''}',
                                      style: AppFontStyle.captionLarge.copyWith(
                                        color: colors.contentPrimary,
                                        fontSize: isTablet ? AppSpacing.s14.unscaled : AppFontSize.md,
                                      ),
                                    ),
                                    if (tennisSet.score != null && tennisSet.score!.isNotEmpty)
                                      Text(
                                        '(${tennisSet.score})',
                                        style: AppFontStyle.captionLarge.copyWith(
                                          color: colors.contentPrimary,
                                          fontSize: isTablet ? AppSpacing.s14.unscaled : AppFontSize.md,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              if (widget.matchEntity.isLive && isLatestItem)
                                Text(
                                  locale.live.toUpperCase(),
                                  style: AppFontStyle.captionCaps.copyWith(
                                    color: colors.statusLive,
                                    fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),

                      AnimatedSize(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        alignment: Alignment.topCenter,
                        child: isExpanded
                            ? Column(
                                children: tennisSet.points.map((point) {
                                  return Container(
                                    margin: EdgeInsets.all(isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
                                    padding: EdgeInsets.all(isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
                                    decoration: BoxDecoration(
                                      color: colors.surfaceElevated,
                                      borderRadius: BorderRadius.circular(
                                        isTablet ? AppSpacing.sm.unscaled : AppRadius.sm,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '${locale.point} ${point.pointNumber}',
                                          style: AppFontStyle.captionLarge.copyWith(
                                            color: colors.contentMuted,
                                            fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                                          ),
                                        ),
                                        Text(
                                          point.score,
                                          style: AppFontStyle.captionMedium.copyWith(
                                            color: colors.primary,
                                            fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              )
                            : const SizedBox(width: double.infinity),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
