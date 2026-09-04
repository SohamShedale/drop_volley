/// Base class for all domain-level failures.
///
/// Unlike [AppException], Failures do not contain stack traces or raw HTTP
/// details, making them safe to expose to domain logic and UI state.
sealed class Failure {
  const Failure(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// Returned when remote API responds with 5xx or unhandled status codes.
final class ServerFailure extends Failure {
  const ServerFailure([super.message = 'An unexpected server error occurred']);
}

/// Returned when internet is unreachable or timeouts occur.
final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Please check your internet connection']);
}

/// Returned when API limits (429) are hit.
final class RateLimitFailure extends Failure {
  const RateLimitFailure([super.message = 'Request limit reached. Try again shortly.']);
}

/// Returned when client sends invalid query parameters or payload (400).
final class BadRequestFailure extends Failure {
  const BadRequestFailure([super.message = 'Invalid request payload']);
}

/// Returned when a specific resource does not exist (404).
final class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Requested resource not found']);
}

/// Returned for local runtime issues (parsing bugs, null assertions).
final class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'Something went wrong']);
}
