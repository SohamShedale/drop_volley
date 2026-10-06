import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/network/api_endpoints.dart';
import 'package:drop_volley/features/following/data/datasource/following_remote_datasource.dart';
import 'package:drop_volley/features/following/data/model/tournament_response_model.dart';

class FollowingRemoteDatasourceImpl implements FollowingRemoteDatasource {
  const FollowingRemoteDatasourceImpl({required this._apiClient, required this._logger});

  final ApiClient _apiClient;
  final AppLogger _logger;

  @override
  Future<TournamentResponseModel> fetchTours() async {
    try {
      final result = await _apiClient.get<Map<String, dynamic>>(ApiEndpoints.tournaments);

      final response = TournamentResponseModel.fromJson(result);

      if (response.success != 1) {
        throw ServerException();
      }

      _logger.info('Successfully fetched tournaments');
      return response;
    } on AppException catch (e, stackTrace) {
      _logger.error('Failed to fetch tournaments', error: e, stackTrace: stackTrace);
      rethrow;
    } catch (e, stackTrace) {
      _logger.error('Unexpected error.', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }
}
