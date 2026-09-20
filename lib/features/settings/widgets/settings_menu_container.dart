import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';

class SettingsMenuContainer extends StatelessWidget {
  const SettingsMenuContainer({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: AppSpacing.s10, horizontal: AppSpacing.s12),
      decoration: BoxDecoration(color: colors.surfaceDefault, borderRadius: BorderRadius.circular(AppRadius.md)),
      child: Material(
        color: context.colors.surfaceDefault,
        child: Column(spacing: AppSpacing.xs, crossAxisAlignment: CrossAxisAlignment.start, children: children),
      ),
    );
  }
}
