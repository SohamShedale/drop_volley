import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';

class NoRankingsWidget extends StatelessWidget {
  const NoRankingsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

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
                      child: Icon(AppIcons.leaderBoardOutline, color: colors.primary),
                    ),
                    Text(
                      locale.couldNotLoadRankingsTitle,
                      style: AppFontStyle.heading3.copyWith(color: colors.contentPrimary),
                    ),
                    Text(
                      locale.couldNotLoadRankingsMessage,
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
