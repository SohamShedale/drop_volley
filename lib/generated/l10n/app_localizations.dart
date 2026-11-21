import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
  ];

  /// No description provided for @matches.
  ///
  /// In en, this message translates to:
  /// **'Matches'**
  String get matches;

  /// No description provided for @rankings.
  ///
  /// In en, this message translates to:
  /// **'Rankings'**
  String get rankings;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @following.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// No description provided for @guide.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get guide;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @appNameDrop.
  ///
  /// In en, this message translates to:
  /// **'Drop'**
  String get appNameDrop;

  /// No description provided for @appNameVolley.
  ///
  /// In en, this message translates to:
  /// **'Volley'**
  String get appNameVolley;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'TRACK  ·  LEARN  ·  ACE'**
  String get splashTagline;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to DropVolley'**
  String get welcome;

  /// No description provided for @signInMessage.
  ///
  /// In en, this message translates to:
  /// **'Sign in to follow players, track matches, and personalize your tennis experience.'**
  String get signInMessage;

  /// No description provided for @fastSecureSignIn.
  ///
  /// In en, this message translates to:
  /// **'FAST & SECURE SIGN IN'**
  String get fastSecureSignIn;

  /// No description provided for @acknowledgeMessage.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you acknowledge that you have read and agree to'**
  String get acknowledgeMessage;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @continueSignInMessage.
  ///
  /// In en, this message translates to:
  /// **'Continue with {providerName}'**
  String continueSignInMessage(String providerName);

  /// No description provided for @connectingSignInMessage.
  ///
  /// In en, this message translates to:
  /// **'Connecting to {providerName}'**
  String connectingSignInMessage(String providerName);

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'An unexpected server error occurred.'**
  String get serverError;

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection.'**
  String get networkError;

  /// No description provided for @rateLimitError.
  ///
  /// In en, this message translates to:
  /// **'Request limit reached. Try again shortly.'**
  String get rateLimitError;

  /// No description provided for @badRequestError.
  ///
  /// In en, this message translates to:
  /// **'Invalid request payload.'**
  String get badRequestError;

  /// No description provided for @notFoundError.
  ///
  /// In en, this message translates to:
  /// **'Requested resource not found.'**
  String get notFoundError;

  /// No description provided for @unexpectedError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get unexpectedError;

  /// No description provided for @authenticationError.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed. Please verify your credentials.'**
  String get authenticationError;

  /// No description provided for @userCancelledError.
  ///
  /// In en, this message translates to:
  /// **'Operation was cancelled by the user.'**
  String get userCancelledError;

  /// No description provided for @sessionExpiredError.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get sessionExpiredError;

  /// No description provided for @invalidCredentialError.
  ///
  /// In en, this message translates to:
  /// **'Invalid credentials.'**
  String get invalidCredentialError;

  /// No description provided for @accountExistsError.
  ///
  /// In en, this message translates to:
  /// **'Account already exists.'**
  String get accountExistsError;

  /// No description provided for @accountLinkRequiredError.
  ///
  /// In en, this message translates to:
  /// **'This email is already associated with another sign-in method. Sign in using your original method.'**
  String get accountLinkRequiredError;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @app.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get app;

  /// No description provided for @supportAndPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Support & Privacy'**
  String get supportAndPrivacy;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @themes.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get themes;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get shareApp;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @loggingOut.
  ///
  /// In en, this message translates to:
  /// **'Logging out...'**
  String get loggingOut;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @shareAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Join me on DropVolley! Follow tennis matches, track live scores, explore player rankings, and stay updated with your favourite players and tournaments. Download now: {appLink}'**
  String shareAppMessage(String appLink);

  /// No description provided for @shareAppSubject.
  ///
  /// In en, this message translates to:
  /// **'Check out DropVolley!'**
  String get shareAppSubject;

  /// No description provided for @supportSubject.
  ///
  /// In en, this message translates to:
  /// **'We\'re here to help'**
  String get supportSubject;

  /// No description provided for @supportMessage.
  ///
  /// In en, this message translates to:
  /// **'Have a question, feedback, or need help with your Drop Volley account? Send an email to our dedicated support team.'**
  String get supportMessage;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again letter'**
  String get somethingWentWrong;

  /// No description provided for @logoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Log Out?'**
  String get logoutTitle;

  /// No description provided for @logoutMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out? You can sign back in anytime to access your followed players and tournaments.'**
  String get logoutMessage;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'This action is permanent and cannot be undone. All your followed tournaments, players, and personal data will be permanently erased.'**
  String get deleteAccountMessage;

  /// No description provided for @loggedInSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Logged in successfully'**
  String get loggedInSuccessfully;

  /// No description provided for @loggedOutSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Logged out successfully'**
  String get loggedOutSuccessfully;

  /// No description provided for @accountDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account deleted successfully'**
  String get accountDeletedSuccessfully;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @live.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get live;

  /// No description provided for @finished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get finished;

  /// No description provided for @noMatchesTitle.
  ///
  /// In en, this message translates to:
  /// **'No Matches Scheduled'**
  String get noMatchesTitle;

  /// No description provided for @noMatchesDescription.
  ///
  /// In en, this message translates to:
  /// **'There are no live or scheduled matches for this date. Follow your favourite players and explore upcoming tours to get personalized updates.'**
  String get noMatchesDescription;

  /// No description provided for @followPlayersAndTours.
  ///
  /// In en, this message translates to:
  /// **'Follow Players & Tours'**
  String get followPlayersAndTours;

  /// No description provided for @browseRankings.
  ///
  /// In en, this message translates to:
  /// **'Browse ATP/WTA Rankings'**
  String get browseRankings;

  /// No description provided for @unableToLoadTitle.
  ///
  /// In en, this message translates to:
  /// **'Unable to Load Matches'**
  String get unableToLoadTitle;

  /// No description provided for @unableToLoadMessage.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t connect to the server to fetch match results. Please check your network connection and try again.'**
  String get unableToLoadMessage;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @matchDetails.
  ///
  /// In en, this message translates to:
  /// **'Match Details'**
  String get matchDetails;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get info;

  /// No description provided for @h2h.
  ///
  /// In en, this message translates to:
  /// **'H2H'**
  String get h2h;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// No description provided for @timeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get timeline;

  /// No description provided for @knockout.
  ///
  /// In en, this message translates to:
  /// **'Knockout'**
  String get knockout;

  /// No description provided for @matchStatisticsLabel.
  ///
  /// In en, this message translates to:
  /// **'Match Statistics Summary'**
  String get matchStatisticsLabel;

  /// No description provided for @noStatistics.
  ///
  /// In en, this message translates to:
  /// **'No statistics available'**
  String get noStatistics;

  /// No description provided for @tournamentAndEventDataLabel.
  ///
  /// In en, this message translates to:
  /// **'Tournament & Event Metadata'**
  String get tournamentAndEventDataLabel;

  /// No description provided for @tournament.
  ///
  /// In en, this message translates to:
  /// **'Tournament'**
  String get tournament;

  /// No description provided for @tournamentType.
  ///
  /// In en, this message translates to:
  /// **'Tournament Type'**
  String get tournamentType;

  /// No description provided for @eventDateAndTime.
  ///
  /// In en, this message translates to:
  /// **'Event Date & Time'**
  String get eventDateAndTime;

  /// No description provided for @round.
  ///
  /// In en, this message translates to:
  /// **'Round'**
  String get round;

  /// No description provided for @set.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get set;

  /// No description provided for @game.
  ///
  /// In en, this message translates to:
  /// **'Game'**
  String get game;

  /// No description provided for @point.
  ///
  /// In en, this message translates to:
  /// **'Point'**
  String get point;

  /// No description provided for @couldNotLoadRankingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load rankings'**
  String get couldNotLoadRankingsTitle;

  /// No description provided for @couldNotLoadRankingsMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while fetching the leaderboard. Please check your connection and try again.'**
  String get couldNotLoadRankingsMessage;

  /// No description provided for @searchPlayers.
  ///
  /// In en, this message translates to:
  /// **'Search Players...'**
  String get searchPlayers;

  /// No description provided for @searchTournaments.
  ///
  /// In en, this message translates to:
  /// **'Search Tournaments...'**
  String get searchTournaments;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @noPlayerFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find any players matching your search. Check your spelling or try a different term.'**
  String get noPlayerFound;

  /// No description provided for @noTourFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find any tournaments matching your search. Check your spelling or try a different term.'**
  String get noTourFound;

  /// No description provided for @hideAll.
  ///
  /// In en, this message translates to:
  /// **'Hide all'**
  String get hideAll;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get showAll;

  /// No description provided for @playerDetails.
  ///
  /// In en, this message translates to:
  /// **'Player Details'**
  String get playerDetails;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get stats;

  /// No description provided for @tournaments.
  ///
  /// In en, this message translates to:
  /// **'Tournaments'**
  String get tournaments;

  /// No description provided for @matchesWon.
  ///
  /// In en, this message translates to:
  /// **'Matches Won'**
  String get matchesWon;

  /// No description provided for @matchesLost.
  ///
  /// In en, this message translates to:
  /// **'Matches Lost'**
  String get matchesLost;

  /// No description provided for @matchRecord.
  ///
  /// In en, this message translates to:
  /// **'Match Record'**
  String get matchRecord;

  /// No description provided for @courtRecord.
  ///
  /// In en, this message translates to:
  /// **'Court Record'**
  String get courtRecord;

  /// No description provided for @titles.
  ///
  /// In en, this message translates to:
  /// **'Titles'**
  String get titles;

  /// No description provided for @rank.
  ///
  /// In en, this message translates to:
  /// **'Rank'**
  String get rank;

  /// No description provided for @noStats.
  ///
  /// In en, this message translates to:
  /// **'No statistics available'**
  String get noStats;

  /// No description provided for @noTournaments.
  ///
  /// In en, this message translates to:
  /// **'No tournaments available'**
  String get noTournaments;

  /// No description provided for @prizeMoney.
  ///
  /// In en, this message translates to:
  /// **'Prize money'**
  String get prizeMoney;

  /// No description provided for @example.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get example;

  /// No description provided for @youtubeLaunchError.
  ///
  /// In en, this message translates to:
  /// **'Could not open YouTube video'**
  String get youtubeLaunchError;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @detailsUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Match details unavailable'**
  String get detailsUnavailableTitle;

  /// No description provided for @detailsUnavailableDescription.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find the details for this match. It may no longer be available, or the match data could not be loaded.'**
  String get detailsUnavailableDescription;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBack;

  /// No description provided for @surface.
  ///
  /// In en, this message translates to:
  /// **'Surface'**
  String get surface;

  /// No description provided for @playersUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'No players data available'**
  String get playersUnavailableTitle;

  /// No description provided for @playersUnavailableDesciption.
  ///
  /// In en, this message translates to:
  /// **'Players data is currently unavailable.'**
  String get playersUnavailableDesciption;

  /// No description provided for @toursUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'No tournaments available'**
  String get toursUnavailableTitle;

  /// No description provided for @toursUnavailableDesciption.
  ///
  /// In en, this message translates to:
  /// **'Tournament data is currently unavailable.'**
  String get toursUnavailableDesciption;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get selectDate;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @confirmDate.
  ///
  /// In en, this message translates to:
  /// **'Confirm date'**
  String get confirmDate;

  /// No description provided for @dataNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Data not available'**
  String get dataNotAvailable;

  /// No description provided for @guideEnglishOnlyNotice.
  ///
  /// In en, this message translates to:
  /// **'Guide content is currently available in English only.'**
  String get guideEnglishOnlyNotice;

  /// No description provided for @reviewerAccess.
  ///
  /// In en, this message translates to:
  /// **'Reviewer Access'**
  String get reviewerAccess;

  /// No description provided for @reviewerSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Reviewer Sign In'**
  String get reviewerSignInTitle;

  /// No description provided for @reviewerSignInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your test reviewer account.'**
  String get reviewerSignInSubtitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required.'**
  String get emailRequired;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required.'**
  String get passwordRequired;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get invalidEmail;

  /// No description provided for @verifyIdentityTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Identity'**
  String get verifyIdentityTitle;

  /// No description provided for @verifyIdentityMessage.
  ///
  /// In en, this message translates to:
  /// **'For security, please sign in with {provider} to confirm account deletion.'**
  String verifyIdentityMessage(String provider);

  /// No description provided for @verifyPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password to confirm account deletion.'**
  String get verifyPasswordSubtitle;

  /// No description provided for @selectProviderTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Account'**
  String get selectProviderTitle;

  /// No description provided for @selectProviderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose which linked account to verify your identity with before deleting your account.'**
  String get selectProviderSubtitle;

  /// No description provided for @deletingAccount.
  ///
  /// In en, this message translates to:
  /// **'Deleting account...'**
  String get deletingAccount;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'fr', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
