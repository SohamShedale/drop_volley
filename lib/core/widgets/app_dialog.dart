import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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

        return Dialog(
          child: Container(
            padding: EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(color: colors.surfaceDefault, borderRadius: BorderRadius.circular(AppRadius.lg)),
            child: Column(
              spacing: AppSpacing.md,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, style: AppFontStyle.bodyLargeBold.copyWith(color: colors.contentPrimary)),

                Text(
                  message,
                  style: AppFontStyle.captionLarge.copyWith(color: colors.contentSecondary),
                  textAlign: TextAlign.center,
                ),

                Row(
                  spacing: AppSpacing.md,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppButton(
                      onTap: () => dialogContext.pop(false),
                      text: cancelButtonLabel ?? locale.cancel,
                      textStyle: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
                      backgroundColor: colors.surfaceElevated,
                    ),
                    AppButton(
                      onTap: () => dialogContext.pop(true),
                      text: confirmButtonLabel,
                      textStyle: AppFontStyle.labelLarge.copyWith(color: colors.onPrimary),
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
