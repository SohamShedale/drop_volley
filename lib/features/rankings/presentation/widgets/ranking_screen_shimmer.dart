import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class RankingScreenShimmer extends StatelessWidget {
  const RankingScreenShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),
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
                margin: EdgeInsets.symmetric(vertical: isTablet ? AppSpacing.xs.unscaled : AppSpacing.s10),
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
                  vertical: isTablet ? AppSpacing.s10.unscaled : AppSpacing.s12,
                ),
                decoration: BoxDecoration(
                  // Use Colors.white inside the Shimmer layout mask.
                  // Shimmer overlays its gradient on top of non-transparent shapes.
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Left Side: Rank, Flag, and Player Name placeholders
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Rank number placeholder
                        Container(
                          width: isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg,
                          height: isTablet ? AppSpacing.s20.unscaled : AppSpacing.s20,
                          color: Colors.white,
                        ),
                        SizedBox(width: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12),
                        // Flag icon placeholder
                        Container(
                          width: isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg,
                          height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                          color: Colors.white,
                        ),
                        SizedBox(width: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12),
                        // Player Name text block placeholder
                        Container(
                          width: isTablet ? AppSpacing.s110.unscaled : AppSpacing.s120,
                          height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                          color: Colors.white,
                        ),
                      ],
                    ),
                    // Right Side: Points and Movement Icon placeholders
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Points text placeholder
                        Container(
                          width: isTablet ? AppSpacing.s40.unscaled : AppSpacing.s40,
                          height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                          color: Colors.white,
                        ),
                        SizedBox(width: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12),
                        // Movement Circle placeholder
                        Container(
                          width: isTablet ? AppSpacing.s28.unscaled : AppSpacing.s28,
                          height: isTablet ? AppSpacing.s28.unscaled : AppSpacing.s28,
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
