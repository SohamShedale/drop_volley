import 'dart:async';

import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.value,
    required this.onTap,
    this.listTileContentColor,
    this.isLoading = false,
  });

  final IconData icon;
  final String title;
  final String? value;
  final VoidCallback onTap;
  final Color? listTileContentColor;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: isLoading
          ? null
          : () {
              unawaited(HapticFeedback.lightImpact());
              onTap.call();
            },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.s14),
        child: Row(
          children: [
            Icon(icon, color: listTileContentColor ?? colors.contentMuted),
            SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Text(
                title,
                style: AppFontStyle.bodyRegular.copyWith(color: listTileContentColor ?? colors.contentPrimary),
              ),
            ),
            if (isLoading)
              SizedBox(
                width: AppSpacing.md,
                height: AppSpacing.md,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(listTileContentColor ?? colors.primary),
                ),
              )
            else ...[
              if (value != null) ...[
                Text(value!, style: AppFontStyle.bodySmall.copyWith(color: colors.contentMuted)),
                SizedBox(width: AppSpacing.sm),
              ],
              Icon(AppIcons.chevronRightRounded, color: listTileContentColor ?? colors.contentMuted),
            ],
          ],
        ),
      ),
    );
  }
}
