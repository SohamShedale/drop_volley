import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';

class NoRankingsWidget extends StatelessWidget {
  const NoRankingsWidget({super.key, required this.iconData, required this.title, this.message, this.iconColor});

  final IconData iconData;
  final Color? iconColor;
  final String title;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Center(
                child: Column(
                  spacing: AppSpacing.sm,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(AppSpacing.s12),
                      decoration: BoxDecoration(color: colors.surfaceElevated, shape: BoxShape.circle),
                      child: Icon(iconData, color: iconColor ?? colors.primary),
                    ),
                    Text(title, style: AppFontStyle.heading3.copyWith(color: colors.contentPrimary)),
                    if (message != null)
                      Text(
                        message!,
                        style: AppFontStyle.bodySmall.copyWith(color: colors.contentSecondary),
                        textAlign: TextAlign.center,
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
