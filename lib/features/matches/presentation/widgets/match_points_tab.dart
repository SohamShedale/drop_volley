import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_font_size.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:flutter/material.dart';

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

    if (widget.matchEntity.pointByPoint.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Center(
          child: Text(locale.dataNotAvailable, style: AppFontStyle.captionLarge.copyWith(color: colors.contentMuted)),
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
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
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
                  margin: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: colors.surfaceDefault,
                    border: Border.all(color: colors.borderSubtle, width: 2),
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Column(
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(AppRadius.lg),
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
                          padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14, vertical: AppSpacing.s10),
                          child: Row(
                            children: [
                              AnimatedRotation(
                                turns: isExpanded ? 0.5 : 0,
                                duration: const Duration(milliseconds: 200),
                                child: Icon(AppIcons.chevronDownRounded, color: colors.contentMuted),
                              ),
                              SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Wrap(
                                  spacing: AppSpacing.sm,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      '${tennisSet.setNumber ?? ''} · '
                                      '${locale.game} '
                                      '${tennisSet.gameNumber ?? ''}',
                                      style: AppFontStyle.captionLarge.copyWith(
                                        color: colors.contentPrimary,
                                        fontSize: AppFontSize.md,
                                      ),
                                    ),
                                    if (tennisSet.score != null && tennisSet.score!.isNotEmpty)
                                      Text(
                                        '(${tennisSet.score})',
                                        style: AppFontStyle.captionLarge.copyWith(
                                          color: colors.contentPrimary,
                                          fontSize: AppFontSize.md,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              if (widget.matchEntity.isLive && isLatestItem)
                                Text(
                                  locale.live.toUpperCase(),
                                  style: AppFontStyle.captionCaps.copyWith(color: colors.statusLive),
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
                                    margin: EdgeInsets.all(AppSpacing.sm),
                                    padding: EdgeInsets.all(AppSpacing.sm),
                                    decoration: BoxDecoration(
                                      color: colors.surfaceElevated,
                                      borderRadius: BorderRadius.circular(AppRadius.sm),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '${locale.point} ${point.pointNumber}',
                                          style: AppFontStyle.captionLarge.copyWith(color: colors.contentMuted),
                                        ),
                                        Text(
                                          point.score,
                                          style: AppFontStyle.captionMedium.copyWith(color: colors.primary),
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
