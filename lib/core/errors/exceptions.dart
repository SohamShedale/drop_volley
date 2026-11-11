/// Base exception class for unexpected network server failures.
sealed class AppException implements Exception {
  const AppException([this.statusCode, this.message]);
  final int? statusCode;
  final String? message;

  @override
  String toString() {
    return '$runtimeType: (Status: $statusCode, Message: $message)';
  }
}

final class ServerException extends AppException {
  const ServerException({int? statusCode, String? message}) : super(statusCode, message);
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException({String? message}) : super(401, message);
}

final class NetworkTimeoutException extends AppException {
  const NetworkTimeoutException({String? message}) : super(null, message);
}

final class NoInternetException extends AppException {
  const NoInternetException({String? message}) : super(null, message);
}

final class BadRequestException extends AppException {
  const BadRequestException({int? statusCode, String? message}) : super(statusCode ?? 400, message);
}

final class NotFoundException extends AppException {
  const NotFoundException({int? statusCode, String? message}) : super(statusCode ?? 404, message);
}

final class RateLimitExceededException extends AppException {
  const RateLimitExceededException({String? message}) : super(429, message);
}

final class AuthenticationException extends AppException {
  const AuthenticationException({String? message}) : super(null, message);
}

final class UserCancelledException extends AppException {
  const UserCancelledException({String? message}) : super(null, message);
}

final class SessionExpiredException extends AppException {
  const SessionExpiredException({String? message}) : super(null, message);
}

final class InvalidCredentialException extends AppException {
  const InvalidCredentialException({String? message}) : super(null, message);
}

final class AccountExistsException extends AppException {
  const AccountExistsException({String? message}) : super(null, message);
}

final class AccountLinkRequiredException extends AppException {
  const AccountLinkRequiredException({this.email, String? message}) : super(null, message);

  final String? email;
}
