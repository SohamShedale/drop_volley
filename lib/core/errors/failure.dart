import 'package:equatable/equatable.dart';

/// Base class for all domain-level failures.
///
/// Unlike [AppException], Failures do not contain stack traces or raw HTTP
/// details, making them safe to expose to domain logic and UI state.
sealed class Failure extends Equatable {
  const Failure({this.message});

  final String? message;

  @override
  List<Object?> get props => [message];
}

/// Returned when remote API responds with 5xx or unhandled status codes.
final class ServerFailure extends Failure {
  const ServerFailure({super.message});
}

/// Returned when internet is unreachable or timeouts occur.
final class NetworkFailure extends Failure {
  const NetworkFailure({super.message});
}

/// Returned when API limits (429) are hit.
final class RateLimitFailure extends Failure {
  const RateLimitFailure({super.message});
}

/// Returned when client sends invalid query parameters or payload (400).
final class BadRequestFailure extends Failure {
  const BadRequestFailure({super.message});
}

/// Returned when a specific resource does not exist (404).
final class NotFoundFailure extends Failure {
  const NotFoundFailure({super.message});
}

/// Returned for local runtime issues (parsing bugs, null assertions).
final class UnexpectedFailure extends Failure {
  const UnexpectedFailure({super.message});
}

/// Returned when user credentials or tokens fail validation (401/403).
final class AuthenticationFailure extends Failure {
  const AuthenticationFailure({super.message});
}

/// Returned when an operation is deliberately aborted by the user.
final class UserCancelledFailure extends Failure {
  const UserCancelledFailure({super.message});
}

/// Returned when auth session/token has lapsed and requires re-login.
final class SessionExpiredFailure extends Failure {
  const SessionExpiredFailure({super.message});
}

/// Returned when auth credentials are invalid.
final class InvalidCredentialFailure extends Failure {
  const InvalidCredentialFailure({super.message});
}

/// Returned when account already exists
final class AccountExistsFailure extends Failure {
  const AccountExistsFailure({super.message});
}

final class AccountLinkRequiredFailure extends Failure {
  const AccountLinkRequiredFailure({this.email, super.message});

  final String? email;

  @override
  List<Object?> get props => [email, message];
}
