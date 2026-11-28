import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class PlayerProfileShimmer extends StatelessWidget {
  const PlayerProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Shimmer.fromColors(
      baseColor: colors.surfaceVariant,
      highlightColor: colors.surfaceElevated,
      child: Column(
        children: [
          // Player header skeleton.
          Padding(
            padding: EdgeInsets.all(isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),
            child: _PlayerHeaderSkeleton(isTablet: isTablet),
          ),

          // Tab bar skeleton.
          _TabBarSkeleton(isTablet: isTablet),

          // Statistics cards skeleton.
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
              child: isTablet
                  ? SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (var i = 0; i < 2; i++)
                                  Padding(
                                    padding: EdgeInsets.only(bottom: AppSpacing.s12.unscaled),
                                    child: const _StatCardSkeleton(isTablet: true),
                                  ),
                              ],
                            ),
                          ),
                          SizedBox(width: AppSpacing.sm.unscaled),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (var i = 0; i < 2; i++)
                                  Padding(
                                    padding: EdgeInsets.only(bottom: AppSpacing.s12.unscaled),
                                    child: const _StatCardSkeleton(isTablet: true),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.62,
                        crossAxisSpacing: 0,
                        mainAxisSpacing: 0,
                      ),
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return const _StatCardSkeleton();
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlayerHeaderSkeleton extends StatelessWidget {
  const _PlayerHeaderSkeleton({this.isTablet = false});

  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Player image.
        Container(
          width: isTablet ? AppSpacing.s72.unscaled : AppSpacing.s72,
          height: isTablet ? AppSpacing.s72.unscaled : AppSpacing.s72,
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        ),

        SizedBox(width: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),

        // Player information.
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SkeletonBox(
                width: isTablet ? AppSpacing.s150.unscaled : 150,
                height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                isTablet: isTablet,
              ),
              SizedBox(height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
              _SkeletonBox(
                width: isTablet ? AppSpacing.s110.unscaled : 110,
                height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
                isTablet: isTablet,
              ),
              SizedBox(height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
              Row(
                children: [
                  _SkeletonBox(
                    width: isTablet ? AppSpacing.s56.unscaled : 55,
                    height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                    isTablet: isTablet,
                  ),
                  SizedBox(width: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
                  _SkeletonBox(
                    width: isTablet ? AppSpacing.xxxl.unscaled : 65,
                    height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                    isTablet: isTablet,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TabBarSkeleton extends StatelessWidget {
  const _TabBarSkeleton({this.isTablet = false});

  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: Center(
                  child: _SkeletonBox(
                    width: isTablet ? AppSpacing.s44.unscaled : 45,
                    height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
                    isTablet: isTablet,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: _SkeletonBox(
                    width: isTablet ? AppSpacing.s76.unscaled : 75,
                    height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
                    isTablet: isTablet,
                  ),
                ),
              ),
            ],
          ),
        ),
        Divider(height: 1, thickness: 1, color: context.colors.borderSubtle),
      ],
    );
  }
}

class _StatCardSkeleton extends StatelessWidget {
  const _StatCardSkeleton({this.isTablet = false});

  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      margin: EdgeInsets.all(isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
      padding: EdgeInsets.all(isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
      decoration: BoxDecoration(
        color: colors.surfaceDefault,
        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Season and type.
          Row(
            children: [
              _SkeletonBox(
                width: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                isTablet: isTablet,
              ),
              SizedBox(width: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
              Expanded(
                child: _SkeletonBox(
                  width: isTablet ? AppSpacing.s44.unscaled : 45,
                  height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                  isTablet: isTablet,
                ),
              ),
            ],
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

          _SkeletonBox(
            width: isTablet ? AppSpacing.xxxl.unscaled : 65,
            height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
            isTablet: isTablet,
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.md),

          Divider(height: 1, color: colors.borderSubtle),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.md),

          // Ranking and titles.
          Row(
            children: [
              Expanded(child: _SkeletonMetric(isTablet: isTablet)),
              SizedBox(width: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
              Expanded(child: _SkeletonMetric(isTablet: isTablet)),
            ],
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.md),

          Divider(height: 1, color: colors.borderSubtle),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.md),

          _SkeletonBox(
            width: isTablet ? AppSpacing.s84.unscaled : 85,
            height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
            isTablet: isTablet,
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.md),

          // Match record.
          Row(
            children: [
              Expanded(
                child: _SkeletonBox(
                  width: isTablet ? AppSpacing.s44.unscaled : 45,
                  height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                  isTablet: isTablet,
                ),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: _SkeletonBox(
                    width: isTablet ? AppSpacing.s44.unscaled : 45,
                    height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                    isTablet: isTablet,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.md),

          Divider(height: 1, color: colors.borderSubtle),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.md),

          // Court records.
          _SkeletonBox(
            width: isTablet ? AppSpacing.s84.unscaled : 85,
            height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
            isTablet: isTablet,
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.md),

          ...List.generate(
            3,
            (index) => Padding(
              padding: EdgeInsets.only(bottom: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _SkeletonBox(
                    width: isTablet ? AppSpacing.s36.unscaled : 35,
                    height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
                    isTablet: isTablet,
                  ),
                  _SkeletonBox(
                    width: isTablet ? AppSpacing.s40.unscaled : 40,
                    height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
                    isTablet: isTablet,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SkeletonMetric extends StatelessWidget {
  const _SkeletonMetric({this.isTablet = false});

  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SkeletonBox(
          width: isTablet ? AppSpacing.s44.unscaled : 45,
          height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
          isTablet: isTablet,
        ),
        SizedBox(height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
        _SkeletonBox(
          width: isTablet ? AppSpacing.s36.unscaled : 35,
          height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
          isTablet: isTablet,
        ),
      ],
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  const _SkeletonBox({required this.width, required this.height, this.isTablet = false});

  final double width;
  final double height;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.xs.unscaled : AppRadius.sm),
      ),
    );
  }
}
