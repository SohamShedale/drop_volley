// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get matches => 'Matchs';

  @override
  String get rankings => 'Classements';

  @override
  String get follow => 'Follow';

  @override
  String get following => 'Abonnements';

  @override
  String get guide => 'Guide';

  @override
  String get settings => 'Paramètres';

  @override
  String get appNameDrop => 'Drop';

  @override
  String get appNameVolley => 'Volley';

  @override
  String get splashTagline => 'SUIVEZ  ·  APPRENEZ  ·  EXCELLEZ';

  @override
  String get welcome => 'Bienvenue sur DropVolley';

  @override
  String get signInMessage =>
      'Connectez-vous pour suivre des joueurs, enregistrer vos matchs et personnaliser votre expérience de tennis.';

  @override
  String get fastSecureSignIn => 'CONNEXION RAPIDE ET SÉCURISÉE';

  @override
  String get acknowledgeMessage =>
      'En continuant, vous reconnaissez avoir lu et accepté les';

  @override
  String get termsOfService => 'Conditions d\'utilisation';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String continueSignInMessage(String providerName) {
    return 'Continuer avec $providerName';
  }

  @override
  String connectingSignInMessage(String providerName) {
    return 'Connexion à $providerName';
  }

  @override
  String get serverError => 'Une erreur de serveur inattendue s\'est produite.';

  @override
  String get networkError => 'Veuillez vérifier votre connexion Internet.';

  @override
  String get rateLimitError =>
      'Limite de requêtes atteinte. Réessayez dans un instant.';

  @override
  String get badRequestError => 'Données de requête non valides.';

  @override
  String get notFoundError => 'Ressource demandée introuvable.';

  @override
  String get unexpectedError => 'Un problème est survenu.';

  @override
  String get authenticationError =>
      'Échec de l\'authentification. Veuillez vérifier vos identifiants.';

  @override
  String get userCancelledError => 'Opération annulée par l\'utilisateur.';

  @override
  String get sessionExpiredError =>
      'Votre session a expiré. Veuillez vous reconnecter.';

  @override
  String get invalidCredentialError => 'Identifiants non valides.';

  @override
  String get accountExistsError => 'Ce compte existe déjà.';

  @override
  String get preferences => 'Préférences';

  @override
  String get app => 'Application';

  @override
  String get supportAndPrivacy => 'Assistance et confidentialité';

  @override
  String get account => 'Compte';

  @override
  String get themes => 'Thèmes';

  @override
  String get theme => 'Thème';

  @override
  String get language => 'Langue';

  @override
  String get notification => 'Notifications';

  @override
  String get shareApp => 'Partager l\'application';

  @override
  String get faq => 'FAQ';

  @override
  String get contactUs => 'Contactez-nous';

  @override
  String get logout => 'Déconnexion';

  @override
  String get delete => 'Supprimer';

  @override
  String get cancel => 'Annuler';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get system => 'Système';

  @override
  String get shareAppMessage =>
      'Rejoignez-moi sur DropVolley pour organiser et disputer des matchs ! Téléchargez l\'application ici : https://dropvolley.com';

  @override
  String get shareAppSubject => 'Découvrez DropVolley !';

  @override
  String get supportSubject => 'Nous sommes là pour vous aider';

  @override
  String get supportMessage =>
      'Une question, une remarque ou besoin d\'aide avec votre compte DropVolley ? Envoyez un e-mail à notre équipe d\'assistance dédiée.';

  @override
  String get somethingWentWrong =>
      'Un problème est survenu. Veuillez réessayer plus tard.';

  @override
  String get logoutTitle => 'Se déconnecter ?';

  @override
  String get logoutMessage =>
      'Êtes-vous sûr de vouloir vous déconnecter ? Vous pourrez vous reconnecter à tout moment pour retrouver vos tournois et joueurs favoris.';

  @override
  String get deleteAccountTitle => 'Supprimer le compte ?';

  @override
  String get deleteAccountMessage =>
      'Cette action est irréversible. L\'ensemble de vos tournois, joueurs favoris et données personnelles seront définitivement supprimés.';

  @override
  String get loggedInSuccessfully => 'Connexion réussie';

  @override
  String get loggedOutSuccessfully => 'Déconnexion réussie';

  @override
  String get accountDeletedSuccessfully => 'Compte supprimé avec succès';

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
}
