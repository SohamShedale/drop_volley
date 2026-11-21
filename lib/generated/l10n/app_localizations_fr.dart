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
  String get follow => 'Suivre';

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
  String get accountLinkRequiredError =>
      'Cette adresse e-mail est déjà associée à un autre mode de connexion. Connectez-vous avec votre méthode d\'origine.';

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
  String get loggingOut => 'Déconnexion en cours...';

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
  String shareAppMessage(String appLink) {
    return 'Rejoignez-moi sur DropVolley pour organiser et disputer des matchs ! Téléchargez l\'application ici : https://dropvolley.com';
  }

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
  String get today => 'Aujourd\'hui';

  @override
  String get yesterday => 'Hier';

  @override
  String get tomorrow => 'Demain';

  @override
  String get live => 'En direct';

  @override
  String get finished => 'Terminé';

  @override
  String get noMatchesTitle => 'Aucun match prévu';

  @override
  String get noMatchesDescription =>
      'Il n\'y a aucun match en direct ni programmé pour cette date. Suivez vos joueurs favoris et découvrez les prochains tournois pour obtenir des mises à jour personnalisées.';

  @override
  String get followPlayersAndTours => 'Suivre joueurs et tournois';

  @override
  String get browseRankings => 'Consulter les classements ATP/WTA';

  @override
  String get unableToLoadTitle => 'Impossible de charger les matchs';

  @override
  String get unableToLoadMessage =>
      'Impossible de contacter le serveur pour récupérer les résultats. Veuillez vérifier votre connexion réseau et réessayer.';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get matchDetails => 'Détails du match';

  @override
  String get overview => 'Aperçu';

  @override
  String get info => 'Infos';

  @override
  String get h2h => 'Face-à-face';

  @override
  String get points => 'Points';

  @override
  String get timeline => 'Chronologie';

  @override
  String get knockout => 'Tableau';

  @override
  String get matchStatisticsLabel => 'Résumé des statistiques du match';

  @override
  String get noStatistics => 'Aucune statistique disponible';

  @override
  String get tournamentAndEventDataLabel =>
      'Métadonnées du tournoi et de l\'événement';

  @override
  String get tournament => 'Tournoi';

  @override
  String get tournamentType => 'Type de tournoi';

  @override
  String get eventDateAndTime => 'Date et heure de l\'événement';

  @override
  String get round => 'Tour';

  @override
  String get set => 'Set';

  @override
  String get game => 'Jeu';

  @override
  String get point => 'Point';

  @override
  String get couldNotLoadRankingsTitle =>
      'Impossible de charger les classements';

  @override
  String get couldNotLoadRankingsMessage =>
      'Une erreur est survenue lors du chargement du classement. Veuillez vérifier votre connexion et réessayer.';

  @override
  String get searchPlayers => 'Rechercher des joueurs...';

  @override
  String get searchTournaments => 'Rechercher des tournois...';

  @override
  String get noResultsFound => 'Aucun résultat trouvé';

  @override
  String get noPlayerFound =>
      'Aucun joueur ne correspond à votre recherche. Vérifiez l\'orthographe ou essayez un autre terme.';

  @override
  String get noTourFound =>
      'Aucun tournoi ne correspond à votre recherche. Vérifiez l\'orthographe ou essayez un autre terme.';

  @override
  String get hideAll => 'Tout masquer';

  @override
  String get showAll => 'Tout afficher';

  @override
  String get playerDetails => 'Détails du joueur';

  @override
  String get age => 'Âge';

  @override
  String get stats => 'Statistiques';

  @override
  String get tournaments => 'Tournois';

  @override
  String get matchesWon => 'Matchs gagnés';

  @override
  String get matchesLost => 'Matchs perdus';

  @override
  String get matchRecord => 'Bilan des matchs';

  @override
  String get courtRecord => 'Bilan par surface';

  @override
  String get titles => 'Titres';

  @override
  String get rank => 'Rang';

  @override
  String get noStats => 'Aucune statistique disponible';

  @override
  String get noTournaments => 'Aucun tournoi disponible';

  @override
  String get prizeMoney => 'Gains en tournoi';

  @override
  String get example => 'Exemple';

  @override
  String get youtubeLaunchError => 'Impossible d\'ouvrir la vidéo YouTube';

  @override
  String get all => 'Tous';

  @override
  String get detailsUnavailableTitle => 'Détails du match indisponibles';

  @override
  String get detailsUnavailableDescription =>
      'Nous n\'avons pas pu trouver les détails de ce match. Il se peut qu\'il ne soit plus disponible ou que les données n\'aient pas pu être chargées.';

  @override
  String get goBack => 'Retour';

  @override
  String get surface => 'Surface';

  @override
  String get playersUnavailableTitle => 'Aucune donnée de joueur disponible';

  @override
  String get playersUnavailableDesciption =>
      'Les données des joueurs ne sont pas disponibles pour le moment.';

  @override
  String get toursUnavailableTitle => 'Aucun tournoi disponible';

  @override
  String get toursUnavailableDesciption =>
      'Les données des tournois ne sont pas disponibles pour le moment.';

  @override
  String get selectDate => 'Sélectionner une date';

  @override
  String get close => 'Fermer';

  @override
  String get confirmDate => 'Confirmer la date';

  @override
  String get dataNotAvailable => 'Données non disponibles';

  @override
  String get guideEnglishOnlyNotice =>
      'Le contenu du guide est actuellement disponible uniquement en anglais.';

  @override
  String get reviewerAccess => 'Accès réviseur';

  @override
  String get reviewerSignInTitle => 'Connexion réviseur';

  @override
  String get reviewerSignInSubtitle =>
      'Connectez-vous avec votre compte de test réviseur.';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get signIn => 'Se connecter';

  @override
  String get emailRequired => 'L\'e-mail est requis.';

  @override
  String get passwordRequired => 'Le mot de passe est requis.';

  @override
  String get invalidEmail => 'Veuillez saisir une adresse e-mail valide.';

  @override
  String get verifyIdentityTitle => 'Vérifiez votre identité';

  @override
  String verifyIdentityMessage(String provider) {
    return 'Par sécurité, veuillez vous connecter avec $provider pour confirmer la suppression du compte.';
  }

  @override
  String get verifyPasswordSubtitle =>
      'Veuillez saisir votre mot de passe pour confirmer la suppression du compte.';

  @override
  String get selectProviderTitle => 'Sélectionner un compte';

  @override
  String get selectProviderSubtitle =>
      'Choisissez le compte associé avec lequel vérifier votre identité avant de supprimer votre compte.';

  @override
  String get deletingAccount => 'Suppression du compte...';

  @override
  String get continueText => 'Continuer';
}
