import 'dart:async';
import 'dart:io';

import 'package:drop_volley/core/constants/app_assets.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/constants/remote_config_keys.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/auth_provider_extension.dart';
import 'package:drop_volley/core/extensions/failure_locale_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/remote_config_service.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/auth/presentation/widgets/auth_provider_button.dart';
import 'package:drop_volley/features/auth/presentation/widgets/auth_providers.dart';
import 'package:drop_volley/features/auth/presentation/widgets/header_widget.dart';
import 'package:drop_volley/features/auth/presentation/widgets/legal_footer.dart';
import 'package:drop_volley/features/auth/presentation/widgets/reviewer_sign_in_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key, this.remoteConfigService});

  final RemoteConfigService? remoteConfigService;

  bool _isReviewAccessEnabled() {
    final service =
        remoteConfigService ?? (getIt.isRegistered<RemoteConfigService>() ? getIt<RemoteConfigService>() : null);
    return service?.getBool(RemoteConfigKeys.reviewerAccessEnabled) ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;
    final reviewAccessEnabled = _isReviewAccessEnabled();

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg,
            vertical: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: Align(
                  alignment: Alignment.center,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isTablet ? 420.0 : double.infinity,
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Spacer(flex: 3),

                          SvgPicture.asset(
                            key: WidgetKeys.loginLogo,
                            AppAssets.logo,
                            width: isTablet ? AppSpacing.xxl.unscaled : AppSpacing.xxl,
                            height: isTablet ? AppSpacing.xxl.unscaled : AppSpacing.xxl,
                            colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
                          ),

                          SizedBox(height: isTablet ? AppSpacing.s10.unscaled : AppSpacing.s10),

                          HeaderWidget(
                            key: WidgetKeys.loginHeader,
                            title: locale.welcome,
                            subtitle: locale.signInMessage,
                            titleStyle: AppFontStyle.heading1.copyWith(
                              color: colors.contentPrimary,
                              fontSize: isTablet ? AppSpacing.lg.unscaled : null,
                            ),
                            subtitleStyle: AppFontStyle.bodyRegular.copyWith(
                              color: colors.contentSecondary,
                              fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                            ),
                          ),

                          const Spacer(flex: 2),

                          BlocConsumer<AuthBloc, AuthState>(
                            listener: (context, state) {
                              final appSnackbar = getIt<SnackbarService>();

                              if (state is AuthAuthenticated) {
                                unawaited(appSnackbar.showSuccess(context, locale.loggedInSuccessfully));
                              } else if (state is AuthFailure) {
                                unawaited(appSnackbar.showError(context, state.failure.localized(locale)));
                              } else if (state is AuthLinkRequired) {
                                unawaited(appSnackbar.showError(context, locale.accountLinkRequiredError));
                              }
                            },
                            builder: (context, state) {
                              final loadingProvider = state is AuthLoading ? state.provider : null;
                              return AuthProviders(
                                key: WidgetKeys.authProviders,
                                dividerLabel: locale.fastSecureSignIn,
                                dividerStyle: AppFontStyle.captionCaps.copyWith(color: colors.contentMuted),
                                dividerColor: colors.borderSubtle,
                                showApple: Platform.isIOS,
                                appleButton: AuthProviderButton(
                                  key: WidgetKeys.appleSignInButton,
                                  defaultLabel: locale.continueSignInMessage(AuthProviderType.apple.displayName),
                                  selectedLabel: locale.connectingSignInMessage(AuthProviderType.apple.displayName),
                                  iconPath: AppAssets.appleIcon,
                                  isSelected: loadingProvider == AuthProviderType.apple,
                                  isLoading: loadingProvider == AuthProviderType.apple,
                                  onPressed: () {
                                    context.read<AuthBloc>().add(SignInRequested(AuthProviderType.apple));
                                  },
                                  backgroundColor: colors.surfaceDefault,
                                  textColor: colors.contentPrimary,
                                  iconColor: colors.contentPrimary,
                                ),
                                googleButton: AuthProviderButton(
                                  key: WidgetKeys.googleSignInButton,
                                  defaultLabel: locale.continueSignInMessage(AuthProviderType.google.displayName),
                                  selectedLabel: locale.connectingSignInMessage(AuthProviderType.google.displayName),
                                  iconPath: AppAssets.googleIcon,
                                  isSelected: loadingProvider == AuthProviderType.google,
                                  isLoading: loadingProvider == AuthProviderType.google,
                                  onPressed: () {
                                    context.read<AuthBloc>().add(SignInRequested(AuthProviderType.google));
                                  },
                                  backgroundColor: colors.surfaceDefault,
                                  textColor: colors.contentPrimary,
                                ),
                                facebookButton: AuthProviderButton(
                                  key: WidgetKeys.facebookSignInButton,
                                  defaultLabel: locale.continueSignInMessage(AuthProviderType.facebook.displayName),
                                  selectedLabel: locale.connectingSignInMessage(AuthProviderType.facebook.displayName),
                                  iconPath: AppAssets.facebookIcon,
                                  isSelected: loadingProvider == AuthProviderType.facebook,
                                  isLoading: loadingProvider == AuthProviderType.facebook,
                                  onPressed: () {
                                    context.read<AuthBloc>().add(SignInRequested(AuthProviderType.facebook));
                                  },
                                  backgroundColor: colors.surfaceDefault,
                                  textColor: colors.contentPrimary,
                                ),
                                reviewerButton: reviewAccessEnabled
                                    ? Center(
                                        child: TextButton(
                                          key: WidgetKeys.reviewerAccessButton,
                                          onPressed: loadingProvider != null
                                              ? null
                                              : () {
                                                  unawaited(ReviewerSignInBottomSheet.show(context: context));
                                                },
                                          style: TextButton.styleFrom(
                                            foregroundColor: colors.primary,
                                            minimumSize: Size.zero,
                                            padding: EdgeInsets.symmetric(
                                              horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                                              vertical: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
                                            ),
                                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                          ),
                                          child: loadingProvider == AuthProviderType.email
                                              ? SizedBox(
                                                  height: isTablet ? AppSpacing.s20.unscaled : AppSpacing.s20,
                                                  width: isTablet ? AppSpacing.s20.unscaled : AppSpacing.s20,
                                                  child: CircularProgressIndicator(
                                                    key: WidgetKeys.authLoadingIndicator,
                                                    strokeWidth: 2.5,
                                                    valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
                                                  ),
                                                )
                                              : Text(
                                                  key: WidgetKeys.authProviderLabel,
                                                  locale.reviewerAccess,
                                                  style: AppFontStyle.labelLarge.copyWith(
                                                    color: colors.primary,
                                                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                                                  ),
                                                ),
                                        ),
                                      )
                                    : null,
                              );
                            },
                          ),

                          SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),

                          LegalFooter(
                            key: WidgetKeys.legalFooter,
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
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
