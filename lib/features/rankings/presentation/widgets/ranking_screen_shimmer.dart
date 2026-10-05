import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class RankingScreenShimmer extends StatelessWidget {
  const RankingScreenShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: SingleChildScrollView(
        child: Shimmer.fromColors(
          baseColor: colors.surfaceDefault,
          highlightColor: colors.surfaceElevated,
          child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 10,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(vertical: AppSpacing.s10),
                padding: EdgeInsets.all(AppSpacing.s12),
                decoration: BoxDecoration(
                  // Use Colors.white inside the Shimmer layout mask.
                  // Shimmer overlays its gradient on top of non-transparent shapes.
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Left Side: Rank, Flag, and Player Name placeholders
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Rank number placeholder
                        Container(width: 24, height: 20, color: Colors.white),
                        SizedBox(width: AppSpacing.s12),
                        // Flag icon placeholder
                        Container(width: 24, height: 16, color: Colors.white),
                        SizedBox(width: AppSpacing.s12),
                        // Player Name text block placeholder
                        Container(width: 120, height: 16, color: Colors.white),
                      ],
                    ),
                    // Right Side: Points and Movement Icon placeholders
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Points text placeholder
                        Container(width: 40, height: 16, color: Colors.white),
                        SizedBox(width: AppSpacing.s12),
                        // Movement Circle placeholder
                        Container(
                          width: 28,
                          height: 28,
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
