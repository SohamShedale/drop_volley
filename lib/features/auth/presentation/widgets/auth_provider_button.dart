import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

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
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return SizedBox(
      height: isTablet ? AppSpacing.s52.unscaled : AppSpacing.s56,
      child: OutlinedButton(
        key: WidgetKeys.authProviderButton,
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: backgroundColor,
          side: BorderSide(color: isSelected ? activeBorderColor : colors.borderSubtle, width: isSelected ? 2.0 : 1.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
            vertical: isTablet ? AppSpacing.sm.unscaled : AppSpacing.md,
          ),
        ),
        child: Row(
          spacing: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12,
          children: [
            SvgPicture.asset(
              key: WidgetKeys.authProviderIcon,
              iconPath,
              height: isTablet ? AppSpacing.xl.unscaled : AppSpacing.xxxl,
              width: isTablet ? AppSpacing.xl.unscaled : AppSpacing.xxxl,
              colorFilter: iconColor != null ? ColorFilter.mode(iconColor!, BlendMode.srcIn) : null,
            ),
            Expanded(
              child: Text(
                key: WidgetKeys.authProviderLabel,
                isSelected ? selectedLabel : defaultLabel,
                style: AppFontStyle.labelLarge.copyWith(
                  color: colors.contentPrimary,
                  fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                ),
              ),
            ),
            if (isLoading && isSelected)
              SizedBox(
                height: isTablet ? AppSpacing.s20.unscaled : AppSpacing.s20,
                width: isTablet ? AppSpacing.s20.unscaled : AppSpacing.s20,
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
