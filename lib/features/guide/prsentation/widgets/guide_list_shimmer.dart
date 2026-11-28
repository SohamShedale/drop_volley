import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class GuideListShimmer extends StatelessWidget {
  const GuideListShimmer({super.key, this.itemCount = 20});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Padding(
      padding: EdgeInsets.only(
        left: isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
        right: isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
      ),
      child: ListView.builder(
        itemCount: itemCount,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: isTablet ? AppSpacing.s12.unscaled : AppSpacing.md),
            decoration: BoxDecoration(
              color: colors.surfaceDefault,
              border: Border.all(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
              borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
            ),
            child: Padding(
              padding: EdgeInsets.all(isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12),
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
                          _ShimmerLine(width: double.infinity, isTablet: isTablet),
                          SizedBox(height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
                          if (index % 3 == 0)
                            _ShimmerLine(
                              width: isTablet ? AppSpacing.s150.unscaled : AppSpacing.s150,
                              isTablet: isTablet,
                            ),
                        ],
                      ),
                    ),
                    SizedBox(width: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg,
                      color: colors.contentMuted,
                    ),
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
  const _ShimmerLine({required this.width, required this.isTablet});

  final double width;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: isTablet ? AppSpacing.s14.unscaled : AppSpacing.s14,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.xs.unscaled : AppRadius.sm),
      ),
    );
  }
}
