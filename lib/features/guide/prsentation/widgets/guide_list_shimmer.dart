import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class GuideListShimmer extends StatelessWidget {
  const GuideListShimmer({super.key, this.itemCount = 20});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Padding(
      padding: EdgeInsets.only(left: AppSpacing.s12, right: AppSpacing.s12),
      child: ListView.builder(
        itemCount: itemCount,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: AppSpacing.md),
            decoration: BoxDecoration(
              color: colors.surfaceDefault,
              border: Border.all(color: colors.borderSubtle),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.s12),
              child: Shimmer.fromColors(
                baseColor: colors.borderSubtle,
                highlightColor: colors.surfaceDefault,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _ShimmerLine(width: double.infinity),
                          SizedBox(height: AppSpacing.sm),
                          if (index % 3 == 0) _ShimmerLine(width: 180),
                        ],
                      ),
                    ),
                    SizedBox(width: AppSpacing.md),
                    Icon(Icons.keyboard_arrow_down_rounded, size: 24, color: colors.contentMuted),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ShimmerLine extends StatelessWidget {
  const _ShimmerLine({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 14,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppRadius.sm)),
    );
  }
}
