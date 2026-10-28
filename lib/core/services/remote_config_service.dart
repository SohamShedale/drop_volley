import 'dart:async';
import 'package:drop_volley/core/constants/remote_config_keys.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:firebase_core/firebase_core.dart';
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
  RemoteConfigServiceImpl(this._remoteConfig, this._logger);

  final FirebaseRemoteConfig _remoteConfig;
  final AppLogger _logger;

  static const int _maxAttempts = 3;

  StreamSubscription<RemoteConfigUpdate>? _configUpdateSubscription;
  bool _initialized = false;

  @override
  Future<void> initialize() async {
    if (_initialized) return;

    try {
      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 15),
          minimumFetchInterval: kDebugMode ? Duration.zero : const Duration(hours: 1),
        ),
      );

      // Defaults are available even when the server cannot be reached.
      await _remoteConfig.setDefaults(RemoteConfigKeys.defaults);

      _initialized = true;

      // Register the listener before fetching so a failed initial fetch
      // doesn't prevent real-time updates from being subscribed to.
      _listenForUpdates();

      await _fetchAndActivateWithRetry();
    } catch (e, stackTrace) {
      _logger.error('Failed to initialize Remote Config', error: e, stackTrace: stackTrace);
    }
  }

  Future<void> _fetchAndActivateWithRetry() async {
    for (var attempt = 1; attempt <= _maxAttempts; attempt++) {
      try {
        final updated = await _remoteConfig.fetchAndActivate();

        _logger.info(
          'Remote Config fetch succeeded. '
          'Activated new values: $updated',
        );

        return;
      } on FirebaseException catch (e, stackTrace) {
        final shouldRetry = _isRetryableError(e) && attempt < _maxAttempts;

        if (!shouldRetry) {
          _logger.error(
            'Remote Config fetch failed after $attempt attempt(s). '
            'Using existing activated values and defaults where needed.',
            error: e,
            stackTrace: stackTrace,
          );
          return;
        }

        // Exponential backoff: 2 seconds, then 4 seconds.
        final delay = Duration(seconds: 1 << attempt);

        _logger.info(
          'Remote Config fetch failed on attempt $attempt '
          '(${e.code}). Retrying in ${delay.inSeconds} seconds.',
        );

        await Future<void>.delayed(delay);
      } catch (e, stackTrace) {
        // Unexpected errors aren't automatically retried.
        _logger.error('Unexpected Remote Config fetch error', error: e, stackTrace: stackTrace);
        return;
      }
    }
  }

  bool _isRetryableError(FirebaseException error) {
    return switch (error.code) {
      'remote-config-server-error' ||
      'remote-config-fetch-timeout' ||
      'network-request-failed' ||
      'network-error' => true,
      _ => false,
    };
  }

  void _listenForUpdates() {
    if (_configUpdateSubscription != null) return;

    _configUpdateSubscription = _remoteConfig.onConfigUpdated.listen(
      (event) async {
        try {
          final activated = await _remoteConfig.activate();

          _logger.info(
            'Remote Config real-time update received. '
            'Updated keys: ${event.updatedKeys}. '
            'New values activated: $activated',
          );
        } catch (e, stackTrace) {
          _logger.error('Failed to activate real-time Remote Config update', error: e, stackTrace: stackTrace);
        }
      },
      onError: (Object error, StackTrace stackTrace) {
        _logger.error('Remote Config real-time listener failed', error: error, stackTrace: stackTrace);
      },
    );
  }

  @override
  bool getBool(String key) => _remoteConfig.getBool(key);

  @override
  String getString(String key) => _remoteConfig.getString(key);

  @override
  int getInt(String key) => _remoteConfig.getInt(key);

  @override
  double getDouble(String key) => _remoteConfig.getDouble(key);

  Future<void> dispose() async {
    await _configUpdateSubscription?.cancel();
    _configUpdateSubscription = null;
    _initialized = false;
  }
}
