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
  String get follow => 'Seguir';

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
  String get acknowledgeMessage =>
      'Al continuar, confirmas que has leído y aceptas los';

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
  String get rateLimitError =>
      'Límite de solicitudes alcanzado. Vuelve a intentarlo en unos instantes.';

  @override
  String get badRequestError => 'Carga de solicitud no válida.';

  @override
  String get notFoundError => 'No se encontró el recurso solicitado.';

  @override
  String get unexpectedError => 'Algo salió mal.';

  @override
  String get authenticationError =>
      'Error de autenticación. Verifica tus credenciales.';

  @override
  String get userCancelledError => 'Operación cancelada por el usuario.';

  @override
  String get sessionExpiredError =>
      'Tu sesión ha caducado. Vuelve a iniciar sesión.';

  @override
  String get invalidCredentialError => 'Credenciales no válidas.';

  @override
  String get accountExistsError => 'La cuenta ya existe.';

  @override
  String get accountLinkRequiredError =>
      'Este correo ya está asociado a otro método de inicio de sesión. Inicia sesión con tu método original.';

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
  String get loggingOut => 'Cerrando sesión...';

  @override
  String get delete => 'Eliminar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get system => 'Sistema';

  @override
  String shareAppMessage(String appLink) {
    return '¡Únete a mí en DropVolley para organizar y jugar partidos! Descárgala aquí: https://dropvolley.com';
  }

  @override
  String get shareAppSubject => '¡Echa un vistazo a DropVolley!';

  @override
  String get supportSubject => 'Estamos aquí para ayudarte';

  @override
  String get supportMessage =>
      '¿Tienes alguna pregunta, comentario o necesitas ayuda con tu cuenta de DropVolley? Envía un correo electrónico a nuestro equipo de soporte dedicado.';

  @override
  String get somethingWentWrong =>
      'Algo salió mal. Vuelve a intentarlo más tarde.';

  @override
  String get logoutTitle => '¿Cerrar sesión?';

  @override
  String get logoutMessage =>
      '¿Seguro que quieres cerrar sesión? Puedes volver a iniciar sesión en cualquier momento para acceder a tus torneos y jugadores seguidos.';

  @override
  String get deleteAccountTitle => '¿Eliminar cuenta?';

  @override
  String get deleteAccountMessage =>
      'Esta acción es definitiva y no se puede deshacer. Todos tus torneos y jugadores seguidos, así como tus datos personales, se borrarán permanentemente.';

  @override
  String get loggedInSuccessfully => 'Sesión iniciada con éxito';

  @override
  String get loggedOutSuccessfully => 'Sesión cerrada con éxito';

  @override
  String get accountDeletedSuccessfully => 'Cuenta eliminada con éxito';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get tomorrow => 'Mañana';

  @override
  String get live => 'En directo';

  @override
  String get finished => 'Finalizado';

  @override
  String get noMatchesTitle => 'No hay partidos programados';

  @override
  String get noMatchesDescription =>
      'No hay partidos en directo ni programados para esta fecha. Sigue a tus jugadores favoritos y explora los próximos torneos para recibir novedades personalizadas.';

  @override
  String get followPlayersAndTours => 'Seguir jugadores y torneos';

  @override
  String get browseRankings => 'Explorar clasificaciones ATP/WTA';

  @override
  String get unableToLoadTitle => 'No se pudieron cargar los partidos';

  @override
  String get unableToLoadMessage =>
      'No pudimos conectar con el servidor para obtener los resultados. Comprueba tu conexión de red e inténtalo de nuevo.';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get matchDetails => 'Detalles del partido';

  @override
  String get overview => 'Resumen';

  @override
  String get info => 'Información';

  @override
  String get h2h => 'H2H';

  @override
  String get points => 'Puntos';

  @override
  String get timeline => 'Cronología';

  @override
  String get knockout => 'Cuadro';

  @override
  String get matchStatisticsLabel => 'Resumen de estadísticas del partido';

  @override
  String get noStatistics => 'No hay estadísticas disponibles';

  @override
  String get tournamentAndEventDataLabel => 'Metadatos del torneo y evento';

  @override
  String get tournament => 'Torneo';

  @override
  String get tournamentType => 'Tipo de torneo';

  @override
  String get eventDateAndTime => 'Fecha y hora del evento';

  @override
  String get round => 'Ronda';

  @override
  String get set => 'Set';

  @override
  String get game => 'Juego';

  @override
  String get point => 'Punto';

  @override
  String get couldNotLoadRankingsTitle =>
      'No se pudieron cargar las clasificaciones';

  @override
  String get couldNotLoadRankingsMessage =>
      'Algo salió mal al obtener la tabla de clasificación. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get searchPlayers => 'Buscar jugadores...';

  @override
  String get searchTournaments => 'Buscar torneos...';

  @override
  String get noResultsFound => 'No se encontraron resultados';

  @override
  String get noPlayerFound =>
      'No pudimos encontrar jugadores que coincidan con tu búsqueda. Revisa la ortografía o intenta con otro término.';

  @override
  String get noTourFound =>
      'No pudimos encontrar torneos que coincidan con tu búsqueda. Revisa la ortografía o intenta con otro término.';

  @override
  String get hideAll => 'Ocultar todo';

  @override
  String get showAll => 'Mostrar todo';

  @override
  String get playerDetails => 'Detalles del jugador';

  @override
  String get age => 'Edad';

  @override
  String get stats => 'Estadísticas';

  @override
  String get tournaments => 'Torneos';

  @override
  String get matchesWon => 'Partidos ganados';

  @override
  String get matchesLost => 'Partidos perdidos';

  @override
  String get matchRecord => 'Historial de partidos';

  @override
  String get courtRecord => 'Historial por superficie';

  @override
  String get titles => 'Títulos';

  @override
  String get rank => 'Puesto';

  @override
  String get noStats => 'No hay estadísticas disponibles';

  @override
  String get noTournaments => 'No hay torneos disponibles';

  @override
  String get prizeMoney => 'Premios en metálico';

  @override
  String get example => 'Ejemplo';

  @override
  String get youtubeLaunchError => 'No se pudo abrir el vídeo de YouTube';

  @override
  String get all => 'Todos';

  @override
  String get detailsUnavailableTitle => 'Detalles del partido no disponibles';

  @override
  String get detailsUnavailableDescription =>
      'No pudimos encontrar los detalles de este partido. Es posible que ya no esté disponible o que no se hayan podido cargar sus datos.';

  @override
  String get goBack => 'Volver';

  @override
  String get surface => 'Superficie';

  @override
  String get playersUnavailableTitle => 'No hay datos de jugadores disponibles';

  @override
  String get playersUnavailableDesciption =>
      'La información de los jugadores no está disponible en este momento.';

  @override
  String get toursUnavailableTitle => 'No hay torneos disponibles';

  @override
  String get toursUnavailableDesciption =>
      'La información de los torneos no está disponible en este momento.';

  @override
  String get selectDate => 'Seleccionar fecha';

  @override
  String get close => 'Cerrar';

  @override
  String get confirmDate => 'Confirmar fecha';

  @override
  String get dataNotAvailable => 'Datos no disponibles';

  @override
  String get guideEnglishOnlyNotice =>
      'El contenido de la guía solo está disponible en inglés actualmente.';

  @override
  String get reviewerAccess => 'Acceso de revisor';

  @override
  String get reviewerSignInTitle => 'Iniciar sesión de revisor';

  @override
  String get reviewerSignInSubtitle =>
      'Inicia sesión con tu cuenta de prueba para revisores.';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get emailRequired => 'El correo electrónico es obligatorio.';

  @override
  String get passwordRequired => 'La contraseña es obligatoria.';

  @override
  String get invalidEmail =>
      'Introduce una dirección de correo electrónico válida.';

  @override
  String get verifyIdentityTitle => 'Verifica tu identidad';

  @override
  String verifyIdentityMessage(String provider) {
    return 'Por seguridad, inicia sesión con $provider para confirmar la eliminación de la cuenta.';
  }

  @override
  String get verifyPasswordSubtitle =>
      'Introduce tu contraseña para confirmar la eliminación de la cuenta.';

  @override
  String get selectProviderTitle => 'Seleccionar cuenta';

  @override
  String get selectProviderSubtitle =>
      'Elige con qué cuenta vinculada deseas verificar tu identidad antes de eliminar tu cuenta.';

  @override
  String get deletingAccount => 'Eliminando cuenta...';

  @override
  String get continueText => 'Continuar';
}
