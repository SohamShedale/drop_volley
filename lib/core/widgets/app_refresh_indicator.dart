import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';

class AppRefreshIndicator extends StatelessWidget {
  const AppRefreshIndicator({super.key, required this.onRefresh, required this.child});

  final Widget child;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator.adaptive(
      color: context.colors.primary,
      backgroundColor: context.colors.surfaceElevated,
      onRefresh: onRefresh,
      child: child,
    );
  }
}
