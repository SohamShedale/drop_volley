final class NetworkConstants {
  const NetworkConstants._();

  static const String baseUrl = 'https://api.api-tennis.com/tennis';

  static const Duration connectionTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 10);
  static const Duration sendTimeout = Duration(seconds: 10);
}
