import 'package:dio/dio.dart';
import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/network/network_constants.dart';

/// Concrete HTTP client powered by [Dio] implementing [ApiClient].
final class DioClient implements ApiClient {
  DioClient(this._dio) {
    _dio
      ..options.baseUrl = NetworkConstants.baseUrl
      ..options.connectTimeout = NetworkConstants.connectionTimeout
      ..options.receiveTimeout = NetworkConstants.receiveTimeout
      ..options.sendTimeout = NetworkConstants.sendTimeout
      ..options.headers = {'Content-Type': 'application/json', 'Accept': 'application/json'};
  }

  final Dio _dio;

  @override
  Future<T> get<T>(String path, {Map<String, dynamic>? queryParameters, Map<String, dynamic>? headers}) async {
    try {
      final response = await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return response.data as T;
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<T> post<T>(String path, {data, Map<String, dynamic>? queryParameters, Map<String, dynamic>? headers}) async {
    try {
      final response = await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return response.data as T;
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<T> put<T>(String path, {data, Map<String, dynamic>? queryParameters, Map<String, dynamic>? headers}) async {
    try {
      final response = await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return response.data as T;
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<T> delete<T>(String path, {data, Map<String, dynamic>? queryParameters, Map<String, dynamic>? headers}) async {
    try {
      final response = await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return response.data as T;
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  AppException _handleDioException(DioException error) {
    switch (error.type) {
      case DioException.connectionTimeout:
      case DioException.sendTimeout:
      case DioException.receiveTimeout:
        return const NetworkTimeoutException();

      case DioException.badResponse:
        final statusCode = error.response?.statusCode;
        return switch (statusCode) {
          400 => BadRequestException(statusCode: statusCode),
          401 => const UnauthorizedException(),
          404 => NotFoundException(statusCode: statusCode),
          429 => const RateLimitExceededException(),
          (>= 500 && <= 599)? => ServerException(statusCode: statusCode),
          _ => ServerException(statusCode: statusCode),
        };

      case DioException.connectionError:
        return const NoInternetException();

      default:
        return ServerException(statusCode: error.response?.statusCode);
    }
  }
}
