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
      ..options.headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'X-RapidAPI-Host': 'tennis-api-atp-wta-itf.p.rapidapi.com',
        // TODO: Add real api key
        'X-RapidAPI-Key': '',
      };
  }

  final Dio _dio;

  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters, Map<String, dynamic>? headers}) async {
    try {
      final response = await _dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<dynamic> post(
    String path, {
    data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.post<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<dynamic> put(String path, {data, Map<String, dynamic>? queryParameters, Map<String, dynamic>? headers}) async {
    try {
      final response = await _dio.put<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  @override
  Future<dynamic> delete(
    String path, {
    data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.delete<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return response.data;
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
