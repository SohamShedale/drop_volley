import 'dart:async';

import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GuideFiltersWidget extends StatelessWidget {
  const GuideFiltersWidget({super.key, required this.label, this.isApplied = false, required this.onTap});

  final String label;
  final bool isApplied;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textColor = isApplied ? colors.primary : colors.contentMuted;
    final borderColor = isApplied ? colors.primary : colors.background;

    return Material(
      color: Colors.transparent,
      child: GestureDetector(
        onTap: () {
          unawaited(HapticFeedback.lightImpact());
          onTap();
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.s12, vertical: AppSpacing.sm),
          decoration: BoxDecoration(
            color: colors.surfaceDefault,
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: Text(label, style: AppFontStyle.captionMedium.copyWith(color: textColor)),
        ),
      ),
    );
  }
}
