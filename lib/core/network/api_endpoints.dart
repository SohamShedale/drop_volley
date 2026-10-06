/// Centralized API endpoint routes and timeout constants.
final class ApiEndpoints {
  const ApiEndpoints._();

  static const String _method = '/?method=';

  // Fixtures
  static const String fixtures = '${_method}get_fixtures';

  // Rankings
  static const String rankings = '${_method}get_standings';

  // Tournamnets
  static const String tournaments = '${_method}get_tournaments';

  // Query Parameters
  static const String dateStart = 'date_start';
  static const String dateStop = 'date_stop';
  static const String timezone = 'timezone';
  static const String eventType = 'event_type';
}
