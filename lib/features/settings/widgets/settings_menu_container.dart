import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class SettingsMenuContainer extends StatelessWidget {
  const SettingsMenuContainer({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: isTablet ? AppSpacing.s10.unscaled : AppSpacing.s10,
        horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceDefault,
        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
      ),
      child: Material(
        color: context.colors.surfaceDefault,
        child: Column(
          spacing: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }
}
