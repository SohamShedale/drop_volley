import 'dart:io';

import 'package:drop_volley/core/constants/app_assets.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/auth_provider_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/auth/presentation/widgets/auth_provider_button.dart';
import 'package:drop_volley/features/auth/presentation/widgets/auth_providers.dart';
import 'package:drop_volley/features/auth/presentation/widgets/header_widget.dart';
import 'package:drop_volley/features/auth/presentation/widgets/legal_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(flex: 3),

              SvgPicture.asset(
                AppAssets.logo,
                width: AppSpacing.xxl,
                height: AppSpacing.xxl,
                colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
              ),

              SizedBox(height: AppSpacing.s10),

              HeaderWidget(
                title: locale.welcome,
                subtitle: locale.signInMessage,
                titleStyle: AppFontStyle.heading1.copyWith(color: colors.contentPrimary),
                subtitleStyle: AppFontStyle.bodyRegular.copyWith(color: colors.contentSecondary),
              ),

              const Spacer(flex: 2),

              AuthProviders(
                dividerLabel: locale.fastSecureSignIn,
                dividerStyle: AppFontStyle.captionCaps.copyWith(color: colors.contentMuted),
                dividerColor: colors.borderSubtle,
                showApple: Platform.isIOS,
                appleButton: AuthProviderButton(
                  defaultLabel: locale.continueSignInMessage(AuthProviderType.apple.displayName),
                  selectedLabel: locale.connectingSignInMessage(AuthProviderType.apple.displayName),
                  iconPath: AppAssets.appleIcon,
                  isSelected: false,
                  isLoading: false,
                  onPressed: () {},
                  backgroundColor: colors.surfaceDefault,
                  textColor: colors.contentPrimary,
                  iconColor: colors.contentPrimary,
                ),
                googleButton: AuthProviderButton(
                  defaultLabel: locale.continueSignInMessage(AuthProviderType.google.displayName),
                  selectedLabel: locale.connectingSignInMessage(AuthProviderType.google.displayName),
                  iconPath: AppAssets.googleIcon,
                  isSelected: false,
                  isLoading: false,
                  onPressed: () {},
                  backgroundColor: colors.surfaceDefault,
                  textColor: colors.contentPrimary,
                ),
                facebookButton: AuthProviderButton(
                  defaultLabel: locale.continueSignInMessage(AuthProviderType.facebook.displayName),
                  selectedLabel: locale.connectingSignInMessage(AuthProviderType.facebook.displayName),
                  iconPath: AppAssets.facebookIcon,
                  isSelected: true,
                  isLoading: true,
                  onPressed: () {},
                  backgroundColor: colors.surfaceDefault,
                  textColor: colors.contentPrimary,
                ),
              ),

              SizedBox(height: AppSpacing.lg),

              LegalFooter(
                acknowledge: locale.acknowledgeMessage,
                terms: locale.termsOfService,
                privacy: locale.privacyPolicy,
                mutedStyle: AppFontStyle.captionMedium.copyWith(color: colors.contentMuted),
                linkStyle: AppFontStyle.captionMedium.copyWith(color: colors.primary),
                accentColor: colors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
