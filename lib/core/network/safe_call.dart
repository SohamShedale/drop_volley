import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/network/result.dart';

/// Wraps any asynchronous remote data source execution in centralized try-catch block.
///
/// Automatically intercepts all [AppException] subclasses
/// and translates them into domain safe [Failure] instances
Future<Result<T, Failure>> safeCall<T>(Future<T> Function() apiCall) async {
  try {
    final response = await apiCall();
    return Result.success(response);
  } on RateLimitExceededException {
    return const Result.failure(RateLimitFailure());
  } on NetworkTimeoutException {
    return const Result.failure(NetworkFailure());
  } on NoInternetException {
    return const Result.failure(NetworkFailure());
  } on NotFoundException {
    return const Result.failure(NotFoundFailure());
  } on BadRequestException {
    return const Result.failure(BadRequestFailure());
  } on ServerException {
    return const Result.failure(ServerFailure());
  } on AuthenticationException {
    return const Result.failure(AuthenticationFailure());
  } on UserCancelledException {
    return const Result.failure(UserCancelledFailure());
  } on SessionExpiredException {
    return const Result.failure(SessionExpiredFailure());
  } on AccountLinkRequiredException catch (error) {
    return Result.failure(AccountLinkRequiredFailure(email: error.email));
  } on AppException {
    return const Result.failure(ServerFailure());
  } catch (e, stackTrace) {
    getIt<AppLogger>().debug('Error', error: e, stackTrace: stackTrace);
    return const Result.failure(UnexpectedFailure());
  }
}
