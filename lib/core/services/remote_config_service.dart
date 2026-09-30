import 'package:drop_volley/core/constants/remote_config_keys.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

abstract interface class RemoteConfigService {
  Future<void> initialize();

  bool getBool(String key);

  String getString(String key);

  int getInt(String key);

  double getDouble(String key);
}

class RemoteConfigServiceImpl implements RemoteConfigService {
  const RemoteConfigServiceImpl(this._remoteConfig, this._logger);

  final FirebaseRemoteConfig _remoteConfig;
  final AppLogger _logger;

  @override
  Future<void> initialize() async {
    try {
      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 15),
          minimumFetchInterval: kDebugMode ? Duration.zero : const Duration(hours: 1),
        ),
      );

      await _remoteConfig.setDefaults(RemoteConfigKeys.defaults);

      final updated = await _remoteConfig.fetchAndActivate();
      _logger.info('Remote config initialized. New values activated: $updated');

      _remoteConfig.onConfigUpdated.listen((event) async {
        await _remoteConfig.activate();
        _logger.info('Remote config updated in real-time for keys: ${event.updatedKeys}');
      });
    } catch (e, stackTrace) {
      _logger.error('Failed to initialize Remote Config', error: e, stackTrace: stackTrace);
    }
  }

  @override
  bool getBool(String key) => _remoteConfig.getBool(key);

  @override
  String getString(String key) => _remoteConfig.getString(key);

  @override
  int getInt(String key) => _remoteConfig.getInt(key);

  @override
  double getDouble(String key) => _remoteConfig.getDouble(key);
}
