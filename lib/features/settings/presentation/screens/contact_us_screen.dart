import 'dart:async';

import 'package:drop_volley/core/design_system/app_font_size.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/email_service.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:flutter/material.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key, required this.supportEmailAddress});

  final String supportEmailAddress;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final appSnackbar = getIt<SnackbarService>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(locale.contactUs, style: AppFontStyle.bodyLarge.copyWith(color: colors.contentPrimary)),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Center(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.s20),
              decoration: BoxDecoration(
                color: colors.surfaceDefault,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Column(
                spacing: AppSpacing.s12,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(AppSpacing.s12),
                    decoration: BoxDecoration(shape: BoxShape.circle, color: colors.surfaceElevated),
                    child: Icon(AppIcons.emailOutline, color: colors.primary),
                  ),

                  Text(locale.supportSubject, style: AppFontStyle.bodyLarge.copyWith(color: colors.contentPrimary)),

                  Text(
                    locale.supportMessage,
                    style: AppFontStyle.captionMedium.copyWith(
                      color: colors.contentSecondary,
                      fontSize: AppFontSize.sm,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(
                    width: double.infinity,
                    child: AppButton(
                      onTap: () async {
                        final success = await EmailService.sendEmail(recipient: supportEmailAddress);

                        if (!success && context.mounted) {
                          unawaited(appSnackbar.showError(context, locale.somethingWentWrong));
                        }
                      },
                      text: supportEmailAddress,
                      backgroundColor: colors.primary,
                      textStyle: AppFontStyle.bodyRegular.copyWith(color: colors.onPrimary, fontSize: AppFontSize.md),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
