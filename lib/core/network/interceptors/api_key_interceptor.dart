import 'package:dio/dio.dart';
import 'package:drop_volley/core/constants/remote_config_keys.dart';
import 'package:drop_volley/core/services/remote_config_service.dart';

class ApiKeyInterceptor extends Interceptor {
  const ApiKeyInterceptor(this._remoteConfigService);

  final RemoteConfigService _remoteConfigService;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final apiKey = _remoteConfigService.getString(RemoteConfigKeys.apiKey);

    options.queryParameters = {if (apiKey.isNotEmpty) 'APIkey': apiKey, ...options.queryParameters};

    return handler.next(options);
  }
}
