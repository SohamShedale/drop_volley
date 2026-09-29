import 'dart:async';
import 'dart:convert';

import 'package:drop_volley/core/constants/remote_config_keys.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/services/remote_config_service.dart';
import 'package:drop_volley/features/matches/data/datasource/live_matches_datasource.dart';
import 'package:drop_volley/features/matches/data/models/match_response_model.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class LiveMatchesDatasourceImpl implements LiveMatchesDatasource {
  LiveMatchesDatasourceImpl({required this._logger, required this._remoteConfigService});

  final AppLogger _logger;
  final RemoteConfigService _remoteConfigService;

  WebSocketChannel? _channel;
  bool _isConnected = false;
  final StreamController<MatchResponseModel> _controller = .broadcast();
  StreamSubscription<Object?>? _subscription;

  @override
  Stream<MatchResponseModel> get stream => _controller.stream;

  @override
  bool get isConnected => _isConnected;

  @override
  Future<void> connect({String? tournamentKey, String? matchKey, String? playerKey}) async {
    if (isConnected) return;

    final uri = Uri(
      scheme: 'wss',
      host: 'wss.api-tennis.com',
      path: '/live',
      queryParameters: {
        'APIkey': _remoteConfigService.getString(RemoteConfigKeys.apiKey),
        'timezone': 'Asia/Kolkata',
        'tournament_key': ?tournamentKey,
        'match_key': ?matchKey,
        'player_key': ?playerKey,
      },
    );

    try {
      _channel = WebSocketChannel.connect(uri);
      _isConnected = true;

      _subscription = _channel!.stream.listen(
        (event) {
          try {
            final json = jsonDecode(event as String) as Map<String, dynamic>;
            final response = MatchResponseModel.fromJson(json);
            _controller.add(response);
          } catch (e, s) {
            _logger.error('Failed to parse websocket message', error: e, stackTrace: s);
          }
        },
        onDone: () {
          _logger.info('Live websocket disconnected');

          _subscription = null;
          _channel = null;
          _isConnected = false;
        },
        onError: (Object error, StackTrace stackTrace) {
          _logger.error('WebSocket error.', error: error, stackTrace: stackTrace);
        },
        cancelOnError: false,
      );
      _logger.info('Live websocket connected.');
    } catch (e, s) {
      _logger.error('Failed to connect websocket', error: e, stackTrace: s);
      rethrow;
    }
  }

  @override
  Future<void> disconnect() async {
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
  }
}
