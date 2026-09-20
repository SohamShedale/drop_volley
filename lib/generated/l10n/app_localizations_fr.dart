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
  String get acknowledgeMessage => 'En continuant, vous reconnaissez avoir lu et accepté les';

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
  String get rateLimitError => 'Limite de requêtes atteinte. Réessayez dans un instant.';

  @override
  String get badRequestError => 'Données de requête non valides.';

  @override
  String get notFoundError => 'Ressource demandée introuvable.';

  @override
  String get unexpectedError => 'Un problème est survenu.';

  @override
  String get authenticationError => 'Échec de l\'authentification. Veuillez vérifier vos identifiants.';

  @override
  String get userCancelledError => 'Opération annulée par l\'utilisateur.';

  @override
  String get sessionExpiredError => 'Votre session a expiré. Veuillez vous reconnecter.';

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
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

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
      'Join me on DropVolley to organize and play volleyball matches! Download here: https://dropvolley.com';

  @override
  String get shareAppSubject => 'Check out DropVolley!';

  @override
  String get supportSubject => 'We\'re here to help';

  @override
  String get supportMessage =>
      'Have a question, feedback, or need help with your Drop Volley account? Send an email to our dedicated support team.';

  @override
  String get somethingWentWrong => 'Something went wrong. Please try again letter';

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
}
