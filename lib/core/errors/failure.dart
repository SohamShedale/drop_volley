import 'package:equatable/equatable.dart';

/// Base class for all domain-level failures.
///
/// Unlike [AppException], Failures do not contain stack traces or raw HTTP
/// details, making them safe to expose to domain logic and UI state.
sealed class Failure extends Equatable {
  const Failure();

  @override
  List<Object?> get props => [];
}

/// Returned when remote API responds with 5xx or unhandled status codes.
final class ServerFailure extends Failure {
  const ServerFailure();
}

/// Returned when internet is unreachable or timeouts occur.
final class NetworkFailure extends Failure {
  const NetworkFailure();
}

/// Returned when API limits (429) are hit.
final class RateLimitFailure extends Failure {
  const RateLimitFailure();
}

/// Returned when client sends invalid query parameters or payload (400).
final class BadRequestFailure extends Failure {
  const BadRequestFailure();
}

/// Returned when a specific resource does not exist (404).
final class NotFoundFailure extends Failure {
  const NotFoundFailure();
}

/// Returned for local runtime issues (parsing bugs, null assertions).
final class UnexpectedFailure extends Failure {
  const UnexpectedFailure();
}

/// Returned when user credentials or tokens fail validation (401/403).
final class AuthenticationFailure extends Failure {
  const AuthenticationFailure();
}

/// Returned when an operation is deliberately aborted by the user.
final class UserCancelledFailure extends Failure {
  const UserCancelledFailure();
}

/// Returned when auth session/token has lapsed and requires re-login.
final class SessionExpiredFailure extends Failure {
  const SessionExpiredFailure();
}

/// Returned when auth credentials are invalid.
final class InvalidCredentialFailure extends Failure {
  const InvalidCredentialFailure();
}

/// Returned when account already exists
final class AccountExistsFailure extends Failure {
  const AccountExistsFailure();
}

final class AccountLinkRequiredFailure extends Failure {
  const AccountLinkRequiredFailure({this.email});

  final String? email;

  @override
  List<Object?> get props => [email];
}
