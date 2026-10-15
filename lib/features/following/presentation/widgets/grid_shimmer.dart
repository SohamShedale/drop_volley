import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class GridShimmer extends StatelessWidget {
  const GridShimmer({super.key, required this.scrollController});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Expanded(
      child: Shimmer.fromColors(
        baseColor: colors.surfaceElevated,
        highlightColor: colors.surfaceDefault,
        child: GridView.builder(
          controller: scrollController,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.82,
            crossAxisSpacing: AppSpacing.s12,
            mainAxisSpacing: AppSpacing.s12,
          ),
          itemCount: 6,
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.all(AppSpacing.s12),
              decoration: BoxDecoration(
                color: colors.surfaceDefault,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              child: Column(
                children: [
                  // Avatar Circle Placeholder
                  Container(
                    width: AppSpacing.xxl,
                    height: AppSpacing.xxl,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                  ),

                  SizedBox(height: AppSpacing.sm),

                  // Name Text Placeholder (2 lines)
                  Container(width: double.infinity, height: 14, color: Colors.white),
                  SizedBox(height: AppSpacing.xs),
                  Container(width: 80, height: 14, color: Colors.white),

                  SizedBox(height: AppSpacing.sm),

                  // Country Row Placeholder
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(width: 24, height: 16, color: Colors.white),
                      SizedBox(width: AppSpacing.xs),
                      Container(width: 50, height: 12, color: Colors.white),
                    ],
                  ),

                  const Spacer(),

                  // Bottom Button Placeholder
                  Container(
                    width: double.infinity,
                    height: AppSpacing.s40,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppRadius.md)),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
