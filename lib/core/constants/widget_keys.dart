import 'package:flutter/widgets.dart';

abstract final class WidgetKeys {
  // Login Screen
  static const loginLogo = Key('login_logo');
  static const loginHeader = Key('login_header');
  static const authProviders = Key('auth_providers');
  static const legalFooter = Key('legal_footer');

  // Auth Buttons
  static const googleSignInButton = Key('google_sign_in_button');
  static const facebookSignInButton = Key('facebook_sign_in_button');
  static const appleSignInButton = Key('apple_sign_in_button');

  // Auth Provider Button
  static const authProviderButton = Key('auth_provider_button');
  static const authProviderIcon = Key('auth_provider_icon');
  static const authProviderLabel = Key('auth_provider_label');

  // Loading Indicators
  static const authLoadingIndicator = Key('auth_loading_indicator');

  // Matches screen
  static const matchesScreen = Key('matches');
}
