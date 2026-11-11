import 'dart:async';
import 'dart:convert';

import 'package:drop_volley/core/constants/remote_config_keys.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/services/remote_config_service.dart';
import 'package:drop_volley/core/utils/timezone_helper.dart';
import 'package:drop_volley/features/matches/data/datasource/live_matches_datasource.dart';
import 'package:drop_volley/features/matches/data/models/match_model.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class LiveMatchesDatasourceImpl implements LiveMatchesDatasource {
  LiveMatchesDatasourceImpl({required this._logger, required this._remoteConfigService});

  final AppLogger _logger;
  final RemoteConfigService _remoteConfigService;

  WebSocketChannel? _channel;
  bool _isConnected = false;
  final StreamController<MatchModel> _controller = .broadcast();
  StreamSubscription<Object?>? _subscription;

  Timer? _reconnectTimer;
  bool _manualDisconnect = false;

  static const _reconnectDelay = Duration(seconds: 5);

  @override
  Stream<MatchModel> get stream => _controller.stream;

  @override
  bool get isConnected => _isConnected;

  @override
  Future<void> connect({String? tournamentKey, String? matchKey, String? playerKey}) async {
    if (_isConnected || _channel != null) {
      return;
    }

    _manualDisconnect = false;

    final timezone = await TimezoneHelper.getDeviceTimezone();

    final uri = Uri(
      scheme: 'wss',
      host: 'wss.api-tennis.com',
      path: '/live',
      queryParameters: {
        'APIkey': _remoteConfigService.getString(RemoteConfigKeys.apiKey),
        'timezone': timezone,
        'tournament_key': ?tournamentKey,
        'match_key': ?matchKey,
        'player_key': ?playerKey,
      },
    );

    try {
      _channel = WebSocketChannel.connect(uri);

      _subscription = _channel!.stream.listen(
        (event) {
          try {
            final List<dynamic> json = jsonDecode(event as String) as List<dynamic>;

            if (json.isEmpty) {
              return;
            }

            for (final item in json) {
              final match = MatchModel.fromJson(item as Map<String, dynamic>);
              _controller.add(match);
            }
          } catch (e, s) {
            _logger.error('Failed to parse websocket message', error: e, stackTrace: s);
          }
        },
        onDone: () {
          _logger.info('Live websocket disconnected');

          _subscription = null;
          _channel = null;
          _isConnected = false;

          if (_manualDisconnect) {
            _scheduleReconnect(tournamentKey: tournamentKey, matchKey: matchKey, playerKey: playerKey);
          }
        },
        onError: (Object error, StackTrace stackTrace) {
          _logger.error('WebSocket error.', error: error, stackTrace: stackTrace);

          _subscription = null;
          _channel = null;
          _isConnected = false;

          if (!_manualDisconnect) {
            _scheduleReconnect(tournamentKey: tournamentKey, matchKey: matchKey, playerKey: playerKey);
          }
        },
        cancelOnError: false,
      );

      _isConnected = true;

      _logger.info('Live websocket connected.');
    } catch (e, s) {
      _logger.error('Failed to connect websocket', error: e, stackTrace: s);
      rethrow;
    }
  }

  @override
  Future<void> disconnect() async {
    _manualDisconnect = true;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;

    await _subscription?.cancel();
    _subscription = null;

    await _channel?.sink.close();
    _channel = null;
    _isConnected = false;
  }

  @override
  Future<void> dispose() async {
    await disconnect();
    await _controller.close();
    _reconnectTimer?.cancel();
  }

  void _scheduleReconnect({String? tournamentKey, String? matchKey, String? playerKey}) {
    _reconnectTimer?.cancel();

    _reconnectTimer = Timer(_reconnectDelay, () async {
      await connect(tournamentKey: tournamentKey, matchKey: matchKey, playerKey: playerKey);
    });
  }
}
