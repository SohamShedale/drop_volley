/// Centralized API endpoint routes and timeout constants.
final class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://tennis-api-atp-wta-itf.p.rapidapi.com';

  // Durations
  static const Duration connectionTimeout = Duration(seconds: 5);
  static const Duration receiveTimeout = Duration(seconds: 10);
  static const Duration sendTimeout = Duration(seconds: 10);
}
