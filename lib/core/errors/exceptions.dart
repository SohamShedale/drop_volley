/// Base exception class for unexpected network server failures.
sealed class AppException implements Exception {
  const AppException([this.statusCode]);
  final int? statusCode;

  @override
  String toString() {
    return '$runtimeType: (Status: $statusCode)';
  }
}

final class ServerException extends AppException {
  const ServerException({int? statusCode}) : super(statusCode);
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException() : super(401);
}

final class NetworkTimeoutException extends AppException {
  const NetworkTimeoutException();
}

final class NoInternetException extends AppException {
  const NoInternetException();
}

final class BadRequestException extends AppException {
  const BadRequestException({int? statusCode}) : super(statusCode ?? 400);
}

final class NotFoundException extends AppException {
  const NotFoundException({int? statusCode}) : super(statusCode ?? 404);
}

final class RateLimitExceededException extends AppException {
  const RateLimitExceededException() : super(429);
}

final class AuthenticationException extends AppException {
  const AuthenticationException();
}

final class UserCancelledException extends AppException {
  const UserCancelledException();
}

final class SessionExpiredException extends AppException {
  const SessionExpiredException();
}

final class InvalidCredentialException extends AppException {
  const InvalidCredentialException();
}

final class AccountExistsException extends AppException {
  const AccountExistsException();
}

final class AccountLinkRequiredException extends AppException {
  const AccountLinkRequiredException({this.email});

  final String? email;
}
