import 'package:equatable/equatable.dart';

///Representing either a successful [data] output or an error [failure].
///
/// ```dart
/// switch (result) {
///   case Success(:final data):
///     emit(Loaded(data));
///   case FailureResult(:final failure):
///     emit(Error(failure.message));
/// }
/// ```
sealed class Result<T, E> extends Equatable {
  const Result();

  const factory Result.success(T data) = Success<T, E>;

  const factory Result.failure(E failure) = FailureResult<T, E>;

  bool get isSuccess => this is Success<T, E>;

  bool get isFailure => this is FailureResult<T, E>;
}

/// Represents the success branch of [Result].
final class Success<T, E> extends Result<T, E> {
  const Success(this.data);
  final T data;

  @override
  List<Object?> get props => [data];
}

/// Represents the failure branch of [Result].
final class FailureResult<T, E> extends Result<T, E> {
  const FailureResult(this.failure);
  final E failure;

  @override
  List<Object?> get props => [failure];
}
