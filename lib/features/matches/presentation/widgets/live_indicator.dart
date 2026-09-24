import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';

class LiveIndicator extends StatelessWidget {
  const LiveIndicator({super.key, this.isEnabled = false});

  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final color = isEnabled ? context.colors.statusLive : context.colors.contentMuted;

    return Container(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.s6, horizontal: AppSpacing.s10),
      decoration: BoxDecoration(
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        spacing: AppSpacing.xs,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          ),
          Text(context.locale.live.toUpperCase(), style: AppFontStyle.captionCaps.copyWith(color: color)),
        ],
      ),
    );
  }
}
