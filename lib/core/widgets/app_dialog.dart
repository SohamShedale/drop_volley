import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final class AppDialog {
  const AppDialog._();

  static Future<bool?> showAppDialog({
    required BuildContext context,
    required String title,
    required String message,
    required String confirmButtonLabel,
    Color? confirmButtonBackgroundColor,
    String? cancelButtonLabel,
    bool isDismissible = true,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: isDismissible,
      builder: (dialogContext) {
        final colors = dialogContext.colors;
        final locale = dialogContext.locale;
        final isTablet = MediaQuery.sizeOf(dialogContext).shortestSide >= 600;

        return Dialog(
          child: Container(
            padding: EdgeInsets.all(isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
            decoration: BoxDecoration(
              color: colors.surfaceDefault,
              borderRadius: BorderRadius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg),
            ),
            child: Column(
              spacing: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: AppFontStyle.bodyLargeBold.copyWith(
                    color: colors.contentPrimary,
                    fontSize: isTablet ? AppSpacing.s18.unscaled : null,
                  ),
                ),

                Text(
                  message,
                  style: AppFontStyle.captionLarge.copyWith(
                    color: colors.contentSecondary,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                  textAlign: TextAlign.center,
                ),

                Row(
                  spacing: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppButton(
                      onTap: () => dialogContext.pop(false),
                      text: cancelButtonLabel ?? locale.cancel,
                      padding: isTablet
                          ? EdgeInsets.symmetric(vertical: AppSpacing.sm.unscaled, horizontal: AppSpacing.md.unscaled)
                          : null,
                      textStyle: AppFontStyle.bodyMedium.copyWith(
                        color: colors.contentPrimary,
                        fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                      ),
                      backgroundColor: colors.surfaceElevated,
                    ),
                    AppButton(
                      onTap: () => dialogContext.pop(true),
                      text: confirmButtonLabel,
                      padding: isTablet
                          ? EdgeInsets.symmetric(vertical: AppSpacing.sm.unscaled, horizontal: AppSpacing.md.unscaled)
                          : null,
                      textStyle: AppFontStyle.labelLarge.copyWith(
                        color: colors.onPrimary,
                        fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                      ),
                      backgroundColor: confirmButtonBackgroundColor ?? colors.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
