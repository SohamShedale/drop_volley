import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class GridShimmer extends StatelessWidget {
  const GridShimmer({super.key, required this.scrollController});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Expanded(
      child: Shimmer.fromColors(
        baseColor: colors.surfaceElevated,
        highlightColor: colors.surfaceDefault,
        child: GridView.builder(
          controller: scrollController,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isTablet ? 4 : 2,
            childAspectRatio: isTablet ? 0.82 : 0.82,
            crossAxisSpacing: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12,
            mainAxisSpacing: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12,
          ),
          itemCount: isTablet ? 8 : 6,
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.all(isTablet ? AppSpacing.s10.unscaled : AppSpacing.s12),
              decoration: BoxDecoration(
                color: colors.surfaceDefault,
                borderRadius: BorderRadius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg),
              ),
              child: Column(
                children: [
                  // Avatar Circle Placeholder
                  Container(
                    width: isTablet ? AppSpacing.xxl.unscaled : AppSpacing.xxl,
                    height: isTablet ? AppSpacing.xxl.unscaled : AppSpacing.xxl,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                  ),

                  SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

                  // Name Text Placeholder (2 lines)
                  Container(
                    width: double.infinity,
                    height: isTablet ? AppSpacing.s14.unscaled : AppSpacing.s14,
                    color: Colors.white,
                  ),
                  SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
                  Container(
                    width: isTablet ? AppSpacing.s80.unscaled : AppSpacing.s80,
                    height: isTablet ? AppSpacing.s14.unscaled : AppSpacing.s14,
                    color: Colors.white,
                  ),

                  SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

                  // Country Row Placeholder
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg,
                        height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                        color: Colors.white,
                      ),
                      SizedBox(width: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
                      Container(
                        width: isTablet ? AppSpacing.s52.unscaled : AppSpacing.s52,
                        height: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12,
                        color: Colors.white,
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Bottom Button Placeholder
                  Container(
                    width: double.infinity,
                    height: isTablet ? AppSpacing.s40.unscaled : AppSpacing.s40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                    ),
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
