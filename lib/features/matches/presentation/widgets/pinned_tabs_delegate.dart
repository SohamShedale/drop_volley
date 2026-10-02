import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';

class PinnedTabsDelegate extends SliverPersistentHeaderDelegate {
  const PinnedTabsDelegate({required this.tabBar});

  @override
  double get minExtent => AppSpacing.xxl;

  @override
  double get maxExtent => AppSpacing.xxxl;

  final Widget tabBar;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Column(
      children: [
        Divider(height: 1, thickness: 1, color: context.colors.surfaceDefault),
        tabBar,
        Divider(height: 1, thickness: 1, color: context.colors.surfaceDefault),
      ],
    );
  }

  @override
  bool shouldRebuild(covariant PinnedTabsDelegate oldDelegate) => false;
}
