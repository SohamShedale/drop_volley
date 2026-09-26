import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class MatchAccordionShimmer extends StatelessWidget {
  const MatchAccordionShimmer({super.key, this.itemCount = 3});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Shimmer.fromColors(
      baseColor: colors.surfaceElevated,
      highlightColor: colors.surfaceDefault,
      child: Container(
        decoration: BoxDecoration(color: colors.surfaceDefault, borderRadius: BorderRadius.circular(AppRadius.md)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header Mirror
            Container(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.s14),
              color: colors.surfaceElevated,
              child: Row(
                children: [
                  _shimmerBox(width: 110, height: 16),
                  SizedBox(width: AppSpacing.sm),
                  _shimmerBox(width: 80, height: 12),
                  const Spacer(),
                  _shimmerBox(width: 14, height: 12), // Match count placeholder
                  SizedBox(width: AppSpacing.xs),
                  _shimmerCircle(18), // Chevron placeholder
                ],
              ),
            ),

            // Item Rows
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: itemCount,
              separatorBuilder: (_, _) => Divider(height: 1, thickness: 1, color: colors.surfaceElevated),
              itemBuilder: (_, _) => const _MatchItemRowShimmer(),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _shimmerBox({double? width, required double height, double radius = 4}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(radius)),
    );
  }

  static Widget _shimmerCircle(double size) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
    );
  }
}

class _MatchItemRowShimmer extends StatelessWidget {
  const _MatchItemRowShimmer();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Match Status & Location Sub-header
          Row(
            children: [
              MatchAccordionShimmer._shimmerBox(width: 80, height: 11),
              const Spacer(),
              MatchAccordionShimmer._shimmerBox(width: 100, height: 11),
            ],
          ),
          SizedBox(height: AppSpacing.s10),

          // Player A Row
          const _PlayerRowShimmer(),
          SizedBox(height: AppSpacing.sm),

          // Player B Row
          const _PlayerRowShimmer(),
        ],
      ),
    );
  }
}

class _PlayerRowShimmer extends StatelessWidget {
  const _PlayerRowShimmer();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Left Column: Player Avatar + Name/Rank
        Expanded(
          child: Row(
            children: [
              MatchAccordionShimmer._shimmerCircle(AppSpacing.lg),
              SizedBox(width: AppSpacing.sm),
              Expanded(child: MatchAccordionShimmer._shimmerBox(height: 14)),
            ],
          ),
        ),

        SizedBox(width: AppSpacing.md),

        // Right Column: 3 Set Scores matching the AppSpacing.lg width
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            3,
            (_) => Container(
              width: AppSpacing.lg,
              alignment: Alignment.centerRight,
              child: MatchAccordionShimmer._shimmerBox(width: 12, height: 14, radius: 2),
            ),
          ),
        ),
      ],
    );
  }
}
