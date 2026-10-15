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
  String get follow => 'Follow';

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
  String get acknowledgeMessage =>
      'Continuando, confermi di aver letto e accettato i';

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
  String get rateLimitError =>
      'Limite di richieste raggiunto. Riprova a breve.';

  @override
  String get badRequestError => 'Payload della richiesta non valido.';

  @override
  String get notFoundError => 'Risorsa richiesta non trovata.';

  @override
  String get unexpectedError => 'Qualcosa è andato storto.';

  @override
  String get authenticationError =>
      'Autenticazione non riuscita. Verifica le tue credenziali.';

  @override
  String get userCancelledError => 'Operazione annullata dall\'utente.';

  @override
  String get sessionExpiredError =>
      'La sessione è scaduta. Effettua nuovamente l\'accesso.';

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
  String get delete => 'Elimina';

  @override
  String get cancel => 'Annulla';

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
      'Unisciti a me su DropVolley per organizzare e giocare partite! Scarica qui: https://dropvolley.com';

  @override
  String get shareAppSubject => 'Dai un\'occhiata a DropVolley!';

  @override
  String get supportSubject => 'Siamo qui per aiutarti';

  @override
  String get supportMessage =>
      'Hai una domanda, un feedback o hai bisogno di aiuto con il tuo account DropVolley? Invia un\'email al nostro team di supporto dedicato.';

  @override
  String get somethingWentWrong =>
      'Qualcosa è andato storto. Riprova più tardi.';

  @override
  String get logoutTitle => 'Disconnettersi?';

  @override
  String get logoutMessage =>
      'Sei sicuro di voler uscire? Puoi accedere nuovamente in qualsiasi momento per accedere ai tornei e ai giocatori che segui.';

  @override
  String get deleteAccountTitle => 'Eliminare l\'account?';

  @override
  String get deleteAccountMessage =>
      'Questa azione è irreversibile e non può essere annullata. Tutti i tuoi tornei e giocatori seguiti e i dati personali verranno cancellati definitivamente.';

  @override
  String get loggedInSuccessfully => 'Accesso effettuato con successo';

  @override
  String get loggedOutSuccessfully => 'Disconnessione completata con successo';

  @override
  String get accountDeletedSuccessfully => 'Account eliminato con successo';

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
