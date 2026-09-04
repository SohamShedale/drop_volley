import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/interceptors/result.dart';

/// Wraps any asynchronous remote data source execution in centralized try-catch block.
///
/// Automatically intercepts all [AppException] subclasses thrown by [DioClient]
/// and translates them into domain safe [Failure] instances
Future<Result<T, Failure>> safeApiCall<T>(Future<T> Function() apiCall) async {
  try {
    final response = await apiCall();
    return Result.success(response);
  } on RateLimitExceededException catch (e) {
    return Result.failure(RateLimitFailure(e.message));
  } on NetworkTimeoutException catch (e) {
    return Result.failure(NetworkFailure(e.message));
  } on NoInternetException catch (e) {
    return Result.failure(NetworkFailure(e.message));
  } on NotFoundException catch (e) {
    return Result.failure(NotFoundFailure(e.message));
  } on BadRequestException catch (e) {
    return Result.failure(BadRequestFailure(e.message));
  } on ServerException catch (e) {
    return Result.failure(ServerFailure(e.message));
  } on AppException catch (e) {
    return Result.failure(ServerFailure(e.message));
  } catch (e) {
    return Result.failure(UnexpectedFailure(e.toString()));
  }
}
