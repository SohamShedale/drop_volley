import 'package:drop_volley/core/design_system/app_icons.dart';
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

    return Container(
      decoration: BoxDecoration(color: colors.surfaceDefault, borderRadius: BorderRadius.circular(AppRadius.lg)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.s14),
            color: colors.surfaceElevated,
            child: Shimmer.fromColors(
              baseColor: colors.surfaceDefault,
              highlightColor: colors.surfaceElevated,
              child: Row(
                children: [
                  _shimmerPill(width: 130, height: 16),
                  SizedBox(width: AppSpacing.sm),
                  _shimmerPill(width: 76, height: 16),
                  SizedBox(width: AppSpacing.sm),
                  _shimmerPill(width: 44, height: 16, radius: 4),
                  const Spacer(),
                  Icon(AppIcons.chevronDownRounded, color: Colors.white, size: 20),
                ],
              ),
            ),
          ),

          Shimmer.fromColors(
            baseColor: colors.surfaceElevated,
            highlightColor: colors.surfaceDefault,
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: itemCount,
              separatorBuilder: (_, _) => Divider(height: 1, thickness: 1, color: colors.surfaceElevated),
              itemBuilder: (_, _) => const _MatchItemRowShimmer(),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _shimmerPill({double? width, required double height, double? radius}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(radius ?? height / 2)),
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
          Row(
            children: [
              MatchAccordionShimmer._shimmerPill(width: 72, height: 10),
              const Spacer(),
              MatchAccordionShimmer._shimmerPill(width: 96, height: 10),
            ],
          ),
          SizedBox(height: AppSpacing.s12),
          const _PlayerScoreRowShimmer(nameWidth: 130),
          SizedBox(height: AppSpacing.sm),
          const _PlayerScoreRowShimmer(nameWidth: 105),
        ],
      ),
    );
  }
}

class _PlayerScoreRowShimmer extends StatelessWidget {
  const _PlayerScoreRowShimmer({required this.nameWidth});

  final double nameWidth;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        MatchAccordionShimmer._shimmerCircle(24),
        SizedBox(width: AppSpacing.sm),
        MatchAccordionShimmer._shimmerPill(width: nameWidth, height: 14),
        const Spacer(),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            3,
            (_) => Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Container(
                width: 22,
                height: 20,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
