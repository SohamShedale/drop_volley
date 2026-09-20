// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get matches => 'Partite';

  @override
  String get rankings => 'Classifiche';

  @override
  String get following => 'Seguiti';

  @override
  String get guide => 'Guida';

  @override
  String get settings => 'Impostazioni';

  @override
  String get appNameDrop => 'Drop';

  @override
  String get appNameVolley => 'Volley';

  @override
  String get splashTagline => 'SEGUI  ·  IMPARA  ·  VINCI';

  @override
  String get welcome => 'Benvenuto su DropVolley';

  @override
  String get signInMessage =>
      'Accedi per seguire i giocatori, monitorare le partite e personalizzare la tua esperienza di tennis.';

  @override
  String get fastSecureSignIn => 'ACCESSO RAPIDO E SICURO';

  @override
  String get acknowledgeMessage => 'Continuando, confermi di aver letto e accettato i';

  @override
  String get termsOfService => 'Termini di servizio';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String continueSignInMessage(String providerName) {
    return 'Continua con $providerName';
  }

  @override
  String connectingSignInMessage(String providerName) {
    return 'Connessione a $providerName';
  }

  @override
  String get serverError => 'Si è verificato un errore imprevisto del server.';

  @override
  String get networkError => 'Controlla la tua connessione Internet.';

  @override
  String get rateLimitError => 'Limite di richieste raggiunto. Riprova a breve.';

  @override
  String get badRequestError => 'Payload della richiesta non valido.';

  @override
  String get notFoundError => 'Risorsa richiesta non trovata.';

  @override
  String get unexpectedError => 'Qualcosa è andato storto.';

  @override
  String get authenticationError => 'Autenticazione non riuscita. Verifica le tue credenziali.';

  @override
  String get userCancelledError => 'Operazione annullata dall\'utente.';

  @override
  String get sessionExpiredError => 'La sessione è scaduta. Effettua nuovamente l\'accesso.';

  @override
  String get invalidCredentialError => 'Credenziali non valide.';

  @override
  String get accountExistsError => 'L\'account esiste già.';

  @override
  String get preferences => 'Preferenze';

  @override
  String get app => 'App';

  @override
  String get supportAndPrivacy => 'Supporto e privacy';

  @override
  String get account => 'Account';

  @override
  String get themes => 'Temi';

  @override
  String get theme => 'Tema';

  @override
  String get language => 'Lingua';

  @override
  String get notification => 'Notifiche';

  @override
  String get shareApp => 'Condividi app';

  @override
  String get faq => 'FAQ';

  @override
  String get contactUs => 'Contattaci';

  @override
  String get logout => 'Disconnetti';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get light => 'Chiaro';

  @override
  String get dark => 'Scuro';

  @override
  String get system => 'Sistema';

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
