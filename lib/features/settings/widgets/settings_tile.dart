import 'dart:async';

import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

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
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: isLoading
          ? null
          : () {
              unawaited(HapticFeedback.lightImpact());
              onTap.call();
            },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s14),
        child: Row(
          children: [
            Icon(
              icon,
              color: listTileContentColor ?? colors.contentMuted,
              size: isTablet ? AppSpacing.lg.unscaled : null,
            ),
            SizedBox(width: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12),
            Expanded(
              child: Text(
                title,
                style: AppFontStyle.bodyRegular.copyWith(
                  color: listTileContentColor ?? colors.contentPrimary,
                  fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                ),
              ),
            ),
            if (isLoading)
              SizedBox(
                width: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                child: CircularProgressIndicator(
                  strokeWidth: AppSpacing.xxs.unscaled,
                  valueColor: AlwaysStoppedAnimation<Color>(listTileContentColor ?? colors.primary),
                ),
              )
            else ...[
              if (value != null) ...[
                Text(
                  value!,
                  style: AppFontStyle.bodySmall.copyWith(
                    color: colors.contentMuted,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                ),
                SizedBox(width: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
              ],
              Icon(
                AppIcons.chevronRightRounded,
                color: listTileContentColor ?? colors.contentMuted,
                size: isTablet ? AppSpacing.lg.unscaled : null,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
