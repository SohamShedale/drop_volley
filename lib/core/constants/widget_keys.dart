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

  // Loading Indicators
  static const authLoadingIndicator = Key('auth_loading_indicator');
}
