import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/network/api_endpoints.dart';
import 'package:drop_volley/features/player-profile/data/datasource/player_profile_remote_datasource.dart';
import 'package:drop_volley/features/player-profile/data/models/player_profile_response_model.dart';

class PlayerProfileRemoteDatasourceImpl implements PlayerProfileRemoteDatasource {
  const PlayerProfileRemoteDatasourceImpl({required this._logger, required this._apiClient});

  final AppLogger _logger;
  final ApiClient _apiClient;

  @override
  Future<PlayerProfileResponseModel> fetchPlayerProfileDetails(int playerId) async {
    try {
      final result = await _apiClient.get<Map<String, dynamic>>(
        ApiEndpoints.playerDetails,
        queryParameters: {ApiEndpoints.playerKey: playerId},
      );

      final response = PlayerProfileResponseModel.fromJson(result);

      if (response.success != 1) {
        throw ServerException();
      }

      _logger.info('Successfully fetch profile details for player id - [$playerId]');
      return response;
    } on AppException catch (e, stackTrace) {
      _logger.error(
        'Error in fetching player profile details for player id - [$playerId]',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    } catch (e, stackTrace) {
      _logger.error('Unexpected error', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }
}
