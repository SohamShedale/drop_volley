import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class PlayerProfileShimmer extends StatelessWidget {
  const PlayerProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Shimmer.fromColors(
      baseColor: colors.surfaceVariant,
      highlightColor: colors.surfaceElevated,
      child: Column(
        children: [
          // Player header skeleton.
          Padding(padding: EdgeInsets.all(AppSpacing.lg), child: const _PlayerHeaderSkeleton()),

          // Tab bar skeleton.
          const _TabBarSkeleton(),

          // Statistics cards skeleton.
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: AppSpacing.sm,
                top: AppSpacing.sm,
                right: AppSpacing.sm,
                bottom: AppSpacing.s80,
              ),
              child: GridView.builder(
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
  const _PlayerHeaderSkeleton();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Player image.
        Container(
          width: AppSpacing.s72,
          height: AppSpacing.s72,
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        ),

        SizedBox(width: AppSpacing.md),

        // Player information.
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SkeletonBox(width: 150, height: AppSpacing.md),
              SizedBox(height: AppSpacing.sm),
              _SkeletonBox(width: 110, height: AppSpacing.sm),
              SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  _SkeletonBox(width: 55, height: AppSpacing.md),
                  SizedBox(width: AppSpacing.sm),
                  _SkeletonBox(width: 65, height: AppSpacing.md),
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
  const _TabBarSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: Center(child: _SkeletonBox(width: 45, height: AppSpacing.sm)),
              ),
              Expanded(
                child: Center(child: _SkeletonBox(width: 75, height: AppSpacing.sm)),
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
  const _StatCardSkeleton();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      margin: EdgeInsets.all(AppSpacing.xs),
      padding: EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: colors.surfaceDefault,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Season and type.
          Row(
            children: [
              _SkeletonBox(width: AppSpacing.md, height: AppSpacing.md),
              SizedBox(width: AppSpacing.xs),
              Expanded(child: _SkeletonBox(width: 45, height: AppSpacing.md)),
            ],
          ),

          SizedBox(height: AppSpacing.sm),

          _SkeletonBox(width: 65, height: AppSpacing.sm),

          SizedBox(height: AppSpacing.md),

          Divider(height: 1, color: colors.borderSubtle),

          SizedBox(height: AppSpacing.md),

          // Ranking and titles.
          Row(
            children: [
              Expanded(child: _SkeletonMetric()),
              SizedBox(width: AppSpacing.sm),
              Expanded(child: _SkeletonMetric()),
            ],
          ),

          SizedBox(height: AppSpacing.md),

          Divider(height: 1, color: colors.borderSubtle),

          SizedBox(height: AppSpacing.md),

          _SkeletonBox(width: 85, height: AppSpacing.sm),

          SizedBox(height: AppSpacing.md),

          // Match record.
          Row(
            children: [
              Expanded(child: _SkeletonBox(width: 45, height: AppSpacing.md)),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: _SkeletonBox(width: 45, height: AppSpacing.md),
                ),
              ),
            ],
          ),

          SizedBox(height: AppSpacing.md),

          Divider(height: 1, color: colors.borderSubtle),

          SizedBox(height: AppSpacing.md),

          // Court records.
          _SkeletonBox(width: 85, height: AppSpacing.sm),

          SizedBox(height: AppSpacing.md),

          ...List.generate(
            3,
            (index) => Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _SkeletonBox(width: 35, height: AppSpacing.sm),
                  _SkeletonBox(width: 40, height: AppSpacing.sm),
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
  const _SkeletonMetric();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SkeletonBox(width: 45, height: AppSpacing.sm),
        SizedBox(height: AppSpacing.sm),
        _SkeletonBox(width: 35, height: AppSpacing.md),
      ],
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  const _SkeletonBox({required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppRadius.sm)),
    );
  }
}
