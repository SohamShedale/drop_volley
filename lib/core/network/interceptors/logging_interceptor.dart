import 'package:dio/dio.dart';
import 'package:drop_volley/core/logger/app_logger.dart';

/// Interceptors that routes HTTP traffic diagnostics to the [AppLogger].
final class LoggingInterceptor extends Interceptor {
  const LoggingInterceptor({required this._logger});

  final AppLogger _logger;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _logger.debug('-->${options.method} ${options.uri}');
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    _logger.debug('<--${response.statusCode} ${response.requestOptions.method} ${response.requestOptions.uri}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _logger.error(
      '<-- HTTP ERROR: ${err.message} on [${err.requestOptions.uri}]',
      error: err.error,
      stackTrace: err.stackTrace,
    );
    handler.next(err);
  }
}
