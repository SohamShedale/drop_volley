import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MatchUnavailableView extends StatelessWidget {
  const MatchUnavailableView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(locale.matchDetails, style: AppFontStyle.bodyLarge.copyWith(color: colors.contentPrimary)),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(color: colors.surfaceDefault, shape: BoxShape.circle),
                child: Icon(AppIcons.sportsTennis, size: 48, color: colors.contentMuted),
              ),
              SizedBox(height: AppSpacing.lg),
              Text(
                locale.detailsUnavailableTitle,
                style: AppFontStyle.labelLarge.copyWith(color: colors.contentPrimary),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSpacing.sm),
              Text(
                locale.detailsUnavailableDescription,
                style: AppFontStyle.bodyMedium.copyWith(color: colors.contentMuted),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSpacing.xl),
              AppButton(
                onTap: () {
                  if (context.canPop()) {
                    context.pop();
                  }
                },
                backgroundColor: colors.primary,
                textStyle: AppFontStyle.bodyMedium.copyWith(color: colors.onPrimary),
                icon: Icon(AppIcons.arrowBack, color: colors.onPrimary),
                text: locale.goBack,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
