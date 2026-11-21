// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get matches => 'Matches';

  @override
  String get rankings => 'Rankings';

  @override
  String get follow => 'Follow';

  @override
  String get following => 'Following';

  @override
  String get guide => 'Guide';

  @override
  String get settings => 'Settings';

  @override
  String get appNameDrop => 'Drop';

  @override
  String get appNameVolley => 'Volley';

  @override
  String get splashTagline => 'TRACK  ·  LEARN  ·  ACE';

  @override
  String get welcome => 'Welcome to DropVolley';

  @override
  String get signInMessage =>
      'Sign in to follow players, track matches, and personalize your tennis experience.';

  @override
  String get fastSecureSignIn => 'FAST & SECURE SIGN IN';

  @override
  String get acknowledgeMessage =>
      'By continuing, you acknowledge that you have read and agree to';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String continueSignInMessage(String providerName) {
    return 'Continue with $providerName';
  }

  @override
  String connectingSignInMessage(String providerName) {
    return 'Connecting to $providerName';
  }

  @override
  String get serverError => 'An unexpected server error occurred.';

  @override
  String get networkError => 'Please check your internet connection.';

  @override
  String get rateLimitError => 'Request limit reached. Try again shortly.';

  @override
  String get badRequestError => 'Invalid request payload.';

  @override
  String get notFoundError => 'Requested resource not found.';

  @override
  String get unexpectedError => 'Something went wrong.';

  @override
  String get authenticationError =>
      'Authentication failed. Please verify your credentials.';

  @override
  String get userCancelledError => 'Operation was cancelled by the user.';

  @override
  String get sessionExpiredError =>
      'Your session has expired. Please sign in again.';

  @override
  String get invalidCredentialError => 'Invalid credentials.';

  @override
  String get accountExistsError => 'Account already exists.';

  @override
  String get accountLinkRequiredError =>
      'This email is already associated with another sign-in method. Sign in using your original method.';

  @override
  String get preferences => 'Preferences';

  @override
  String get app => 'App';

  @override
  String get supportAndPrivacy => 'Support & Privacy';

  @override
  String get account => 'Account';

  @override
  String get themes => 'Themes';

  @override
  String get theme => 'Theme';

  @override
  String get language => 'Language';

  @override
  String get notification => 'Notification';

  @override
  String get shareApp => 'Share App';

  @override
  String get faq => 'FAQ';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get logout => 'Logout';

  @override
  String get loggingOut => 'Logging out...';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';

  @override
  String shareAppMessage(String appLink) {
    return 'Join me on DropVolley! Follow tennis matches, track live scores, explore player rankings, and stay updated with your favourite players and tournaments. Download now: $appLink';
  }

  @override
  String get shareAppSubject => 'Check out DropVolley!';

  @override
  String get supportSubject => 'We\'re here to help';

  @override
  String get supportMessage =>
      'Have a question, feedback, or need help with your Drop Volley account? Send an email to our dedicated support team.';

  @override
  String get somethingWentWrong =>
      'Something went wrong. Please try again letter';

  @override
  String get logoutTitle => 'Log Out?';

  @override
  String get logoutMessage =>
      'Are you sure you want to log out? You can sign back in anytime to access your followed players and tournaments.';

  @override
  String get deleteAccountTitle => 'Delete Account?';

  @override
  String get deleteAccountMessage =>
      'This action is permanent and cannot be undone. All your followed tournaments, players, and personal data will be permanently erased.';

  @override
  String get loggedInSuccessfully => 'Logged in successfully';

  @override
  String get loggedOutSuccessfully => 'Logged out successfully';

  @override
  String get accountDeletedSuccessfully => 'Account deleted successfully';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get live => 'Live';

  @override
  String get finished => 'Finished';

  @override
  String get noMatchesTitle => 'No Matches Scheduled';

  @override
  String get noMatchesDescription =>
      'There are no live or scheduled matches for this date. Follow your favourite players and explore upcoming tours to get personalized updates.';

  @override
  String get followPlayersAndTours => 'Follow Players & Tours';

  @override
  String get browseRankings => 'Browse ATP/WTA Rankings';

  @override
  String get unableToLoadTitle => 'Unable to Load Matches';

  @override
  String get unableToLoadMessage =>
      'We couldn\'t connect to the server to fetch match results. Please check your network connection and try again.';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get matchDetails => 'Match Details';

  @override
  String get overview => 'Overview';

  @override
  String get info => 'Info';

  @override
  String get h2h => 'H2H';

  @override
  String get points => 'Points';

  @override
  String get timeline => 'Timeline';

  @override
  String get knockout => 'Knockout';

  @override
  String get matchStatisticsLabel => 'Match Statistics Summary';

  @override
  String get noStatistics => 'No statistics available';

  @override
  String get tournamentAndEventDataLabel => 'Tournament & Event Metadata';

  @override
  String get tournament => 'Tournament';

  @override
  String get tournamentType => 'Tournament Type';

  @override
  String get eventDateAndTime => 'Event Date & Time';

  @override
  String get round => 'Round';

  @override
  String get set => 'Set';

  @override
  String get game => 'Game';

  @override
  String get point => 'Point';

  @override
  String get couldNotLoadRankingsTitle => 'Couldn\'t load rankings';

  @override
  String get couldNotLoadRankingsMessage =>
      'Something went wrong while fetching the leaderboard. Please check your connection and try again.';

  @override
  String get searchPlayers => 'Search Players...';

  @override
  String get searchTournaments => 'Search Tournaments...';

  @override
  String get noResultsFound => 'No results found';

  @override
  String get noPlayerFound =>
      'We couldn\'t find any players matching your search. Check your spelling or try a different term.';

  @override
  String get noTourFound =>
      'We couldn\'t find any tournaments matching your search. Check your spelling or try a different term.';

  @override
  String get hideAll => 'Hide all';

  @override
  String get showAll => 'Show all';

  @override
  String get playerDetails => 'Player Details';

  @override
  String get age => 'Age';

  @override
  String get stats => 'Stats';

  @override
  String get tournaments => 'Tournaments';

  @override
  String get matchesWon => 'Matches Won';

  @override
  String get matchesLost => 'Matches Lost';

  @override
  String get matchRecord => 'Match Record';

  @override
  String get courtRecord => 'Court Record';

  @override
  String get titles => 'Titles';

  @override
  String get rank => 'Rank';

  @override
  String get noStats => 'No statistics available';

  @override
  String get noTournaments => 'No tournaments available';

  @override
  String get prizeMoney => 'Prize money';

  @override
  String get example => 'Example';

  @override
  String get youtubeLaunchError => 'Could not open YouTube video';

  @override
  String get all => 'All';

  @override
  String get detailsUnavailableTitle => 'Match details unavailable';

  @override
  String get detailsUnavailableDescription =>
      'We couldn\'t find the details for this match. It may no longer be available, or the match data could not be loaded.';

  @override
  String get goBack => 'Go back';

  @override
  String get surface => 'Surface';

  @override
  String get playersUnavailableTitle => 'No players data available';

  @override
  String get playersUnavailableDesciption =>
      'Players data is currently unavailable.';

  @override
  String get toursUnavailableTitle => 'No tournaments available';

  @override
  String get toursUnavailableDesciption =>
      'Tournament data is currently unavailable.';

  @override
  String get selectDate => 'Select date';

  @override
  String get close => 'Close';

  @override
  String get confirmDate => 'Confirm date';

  @override
  String get dataNotAvailable => 'Data not available';

  @override
  String get guideEnglishOnlyNotice =>
      'Guide content is currently available in English only.';

  @override
  String get reviewerAccess => 'Reviewer Access';

  @override
  String get reviewerSignInTitle => 'Reviewer Sign In';

  @override
  String get reviewerSignInSubtitle =>
      'Sign in with your test reviewer account.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get signIn => 'Sign In';

  @override
  String get emailRequired => 'Email is required.';

  @override
  String get passwordRequired => 'Password is required.';

  @override
  String get invalidEmail => 'Please enter a valid email address.';

  @override
  String get verifyIdentityTitle => 'Verify Your Identity';

  @override
  String verifyIdentityMessage(String provider) {
    return 'For security, please sign in with $provider to confirm account deletion.';
  }

  @override
  String get verifyPasswordSubtitle =>
      'Please enter your password to confirm account deletion.';

  @override
  String get selectProviderTitle => 'Select Account';

  @override
  String get selectProviderSubtitle =>
      'Choose which linked account to verify your identity with before deleting your account.';

  @override
  String get deletingAccount => 'Deleting account...';

  @override
  String get continueText => 'Continue';
}
