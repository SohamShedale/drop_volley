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

  // Reviewer Access
  static const reviewerAccessButton = Key('reviewer_access_button');
  static const reviewerBottomSheet = Key('reviewer_bottom_sheet');
  static const reviewerEmailField = Key('reviewer_email_field');
  static const reviewerPasswordField = Key('reviewer_password_field');
  static const reviewerSubmitButton = Key('reviewer_submit_button');

  // Matches screen
  static const matchesScreen = Key('matches');
  static PageStorageKey<String> fixturesDate(String date) => PageStorageKey<String>('fixtures_scroll_$date');
  static const matchOverviewTab = PageStorageKey<String>('match_overview_tab');
  static const matchInfoTab = PageStorageKey<String>('match_info_tab');
  static const matchPointsTab = PageStorageKey<String>('match_points_tab');
}
