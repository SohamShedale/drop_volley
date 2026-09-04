import 'package:dio/dio.dart';
import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/network/api_endpoints.dart';

/// Concrete HTTP client powered by [Dio] implementing [ApiClient].
final class DioClient implements ApiClient {
  DioClient(this._dio) {
    _dio
      ..options.baseUrl = ApiEndpoints.baseUrl
      ..options.connectTimeout = ApiEndpoints.connectionTimeout
      ..options.receiveTimeout = ApiEndpoints.receiveTimeout
      ..options.sendTimeout = ApiEndpoints.sendTimeout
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
        final serverMessage = _extractErrorMessage(error.response?.data);
        return switch (statusCode) {
          400 => BadRequestException(message: serverMessage ?? 'Invalid request', statusCode: statusCode),
          401 => const UnauthorizedException(),
          404 => NotFoundException(message: serverMessage ?? 'Resource not found', statusCode: statusCode),
          429 => const RateLimitExceededException(),
          (>= 500 && <= 599)? => ServerException(
            message: serverMessage ?? 'Internal server error occurred',
            statusCode: statusCode,
          ),
          _ => ServerException(message: serverMessage ?? 'Unexpected error $statusCode', statusCode: statusCode),
        };

      case DioException.connectionError:
        return const NoInternetException();

      default:
        return ServerException(
          message: error.message ?? 'Unexpected error occured',
          statusCode: error.response?.statusCode,
        );
    }
  }

  String? _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['message'] as String? ?? data['error'] as String;
    }
    return null;
  }
}
