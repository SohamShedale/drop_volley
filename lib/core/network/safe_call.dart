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
  } on RateLimitExceededException catch (error) {
    return Result.failure(RateLimitFailure(message: error.message));
  } on NetworkTimeoutException catch (error) {
    return Result.failure(NetworkFailure(message: error.message));
  } on NoInternetException catch (error) {
    return Result.failure(NetworkFailure(message: error.message));
  } on NotFoundException catch (error) {
    return Result.failure(NotFoundFailure(message: error.message));
  } on BadRequestException catch (error) {
    return Result.failure(BadRequestFailure(message: error.message));
  } on ServerException catch (error) {
    return Result.failure(ServerFailure(message: error.message));
  } on InvalidCredentialException catch (error) {
    return Result.failure(InvalidCredentialFailure(message: error.message));
  } on AccountExistsException catch (error) {
    return Result.failure(AccountExistsFailure(message: error.message));
  } on AuthenticationException catch (error) {
    return Result.failure(AuthenticationFailure(message: error.message));
  } on UserCancelledException catch (error) {
    return Result.failure(UserCancelledFailure(message: error.message));
  } on SessionExpiredException catch (error) {
    return Result.failure(SessionExpiredFailure(message: error.message));
  } on AccountLinkRequiredException catch (error) {
    return Result.failure(AccountLinkRequiredFailure(email: error.email, message: error.message));
  } on AppException catch (error) {
    return Result.failure(ServerFailure(message: error.message));
  } catch (e, stackTrace) {
    getIt<AppLogger>().debug('Error', error: e, stackTrace: stackTrace);
    return const Result.failure(UnexpectedFailure());
  }
}
