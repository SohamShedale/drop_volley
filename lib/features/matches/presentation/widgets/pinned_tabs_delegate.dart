import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class PinnedTabsDelegate extends SliverPersistentHeaderDelegate {
  const PinnedTabsDelegate({required this.tabBar, this.tabHeight = 64});

  double get _totalHeight => tabHeight + 2.0;

  @override
  double get minExtent => _totalHeight;

  @override
  double get maxExtent => _totalHeight;

  final Widget tabBar;
  final double tabHeight;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final colors = context.colors;

    return ColoredBox(
      color: colors.background,
      child: Column(
        children: [
          Divider(height: 1, thickness: 1, color: colors.surfaceDefault),
          tabBar,
          Divider(height: 1, thickness: 1, color: colors.surfaceDefault),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant PinnedTabsDelegate oldDelegate) => false;
}
