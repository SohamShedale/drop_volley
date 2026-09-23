import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AuthProviderButton extends StatelessWidget {
  const AuthProviderButton({
    super.key,
    required this.defaultLabel,
    required this.selectedLabel,
    required this.iconPath,
    required this.isSelected,
    required this.isLoading,
    required this.onPressed,
    required this.backgroundColor,
    required this.textColor,
    this.selectedBorderColor,
    this.iconColor,
  }) : assert(!isLoading || isSelected, 'Loading button must be selected');

  final String defaultLabel;
  final String selectedLabel;
  final String iconPath;
  final bool isSelected;
  final bool isLoading;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color textColor;
  final Color? selectedBorderColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final activeBorderColor = selectedBorderColor ?? colors.primary;

    return SizedBox(
      height: AppSpacing.s56,
      child: OutlinedButton(
        key: WidgetKeys.authProviderButton,
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: backgroundColor,
          side: BorderSide(color: isSelected ? activeBorderColor : colors.borderSubtle, width: isSelected ? 2.0 : 1.0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(AppRadius.md)),
          padding: EdgeInsets.all(AppSpacing.md),
        ),
        child: Row(
          spacing: AppSpacing.s12,
          children: [
            SvgPicture.asset(
              key: WidgetKeys.authProviderIcon,
              iconPath,
              height: AppSpacing.xxxl,
              width: AppSpacing.xxxl,
              colorFilter: iconColor != null ? ColorFilter.mode(iconColor!, BlendMode.srcIn) : null,
            ),
            Expanded(
              child: Text(
                key: WidgetKeys.authProviderLabel,
                isSelected ? selectedLabel : defaultLabel,
                style: AppFontStyle.labelLarge.copyWith(color: colors.contentPrimary),
              ),
            ),
            if (isLoading && isSelected)
              SizedBox(
                height: AppSpacing.s20,
                width: AppSpacing.s20,
                child: CircularProgressIndicator(
                  key: WidgetKeys.authLoadingIndicator,
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
