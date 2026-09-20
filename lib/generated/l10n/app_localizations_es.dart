// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get matches => 'Partidos';

  @override
  String get rankings => 'Clasificaciones';

  @override
  String get following => 'Siguiendo';

  @override
  String get guide => 'Guía';

  @override
  String get settings => 'Ajustes';

  @override
  String get appNameDrop => 'Drop';

  @override
  String get appNameVolley => 'Volley';

  @override
  String get splashTagline => 'SIGUE  ·  APRENDE  ·  VENCE';

  @override
  String get welcome => 'Te damos la bienvenida a DropVolley';

  @override
  String get signInMessage =>
      'Inicia sesión para seguir jugadores, registrar partidos y personalizar tu experiencia de tenis.';

  @override
  String get fastSecureSignIn => 'INICIO DE SESIÓN RÁPIDO Y SEGURO';

  @override
  String get acknowledgeMessage => 'Al continuar, confirmas que has leído y aceptas los';

  @override
  String get termsOfService => 'Términos de servicio';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String continueSignInMessage(String providerName) {
    return 'Continuar con $providerName';
  }

  @override
  String connectingSignInMessage(String providerName) {
    return 'Conectando con $providerName';
  }

  @override
  String get serverError => 'Se ha producido un error inesperado del servidor.';

  @override
  String get networkError => 'Comprueba tu conexión a internet.';

  @override
  String get rateLimitError => 'Límite de solicitudes alcanzado. Vuelve a intentarlo en unos instantes.';

  @override
  String get badRequestError => 'Carga de solicitud no válida.';

  @override
  String get notFoundError => 'No se encontró el recurso solicitado.';

  @override
  String get unexpectedError => 'Algo salió mal.';

  @override
  String get authenticationError => 'Error de autenticación. Verifica tus credenciales.';

  @override
  String get userCancelledError => 'Operación cancelada por el usuario.';

  @override
  String get sessionExpiredError => 'Tu sesión ha caducado. Vuelve a iniciar sesión.';

  @override
  String get invalidCredentialError => 'Credenciales no válidas.';

  @override
  String get accountExistsError => 'La cuenta ya existe.';

  @override
  String get preferences => 'Preferencias';

  @override
  String get app => 'Aplicación';

  @override
  String get supportAndPrivacy => 'Soporte y privacidad';

  @override
  String get account => 'Cuenta';

  @override
  String get themes => 'Temas';

  @override
  String get theme => 'Tema';

  @override
  String get language => 'Idioma';

  @override
  String get notification => 'Notificaciones';

  @override
  String get shareApp => 'Compartir app';

  @override
  String get faq => 'Preguntas frecuentes';

  @override
  String get contactUs => 'Contacto';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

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
