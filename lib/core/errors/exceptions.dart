/// Base exception class for unexpected network ans server failures.
sealed class AppException implements Exception {
  const AppException(this.message, [this.statusCode]);
  final String message;
  final int? statusCode;

  @override
  String toString() {
    return '$runtimeType: $message (Status: $statusCode)';
  }
}

final class ServerException extends AppException {
  const ServerException({String message = 'Server encountered an error', int? statusCode}) : super(message, statusCode);
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException({String message = 'Session expired'}) : super(message, 401);
}

final class NetworkTimeoutException extends AppException {
  const NetworkTimeoutException({String message = 'Connection time out'}) : super(message);
}

final class NoInternetException extends AppException {
  const NoInternetException({String messsage = 'No internet connection detected'}) : super(messsage);
}

final class BadRequestException extends AppException {
  const BadRequestException({String message = 'Invalid request parameters', int? statusCode})
    : super(message, statusCode ?? 400);
}

final class NotFoundException extends AppException {
  const NotFoundException({String message = 'Requested resource not found', int? statusCode})
    : super(message, statusCode ?? 404);
}

final class RateLimitExceededException extends AppException {
  const RateLimitExceededException({String message = 'Too many requests. Please try again later.'})
    : super(message, 429);
}
