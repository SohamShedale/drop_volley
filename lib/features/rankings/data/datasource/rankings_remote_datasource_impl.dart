import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/network/api_endpoints.dart';
import 'package:drop_volley/features/rankings/data/datasource/rankings_remote_datasource.dart';
import 'package:drop_volley/features/rankings/data/models/rankings_response_model.dart';

class RankingsRemoteDatasourceImpl implements RankingsRemoteDatasource {
  const RankingsRemoteDatasourceImpl({required this._logger, required this._apiClient});

  final AppLogger _logger;
  final ApiClient _apiClient;

  @override
  Future<RankingsResponseModel> fetchRankings(String type) async {
    try {
      final result = await _apiClient.get<Map<String, dynamic>>(
        ApiEndpoints.rankings,
        queryParameters: {ApiEndpoints.eventType: type},
      );

      final response = RankingsResponseModel.fromJson(result);

      if (response.success != 1) {
        throw ServerException();
      }

      _logger.info('$type rankings fetched successfully');
      return response;
    } on AppException catch (e, stackTrace) {
      _logger.error('Error in fetching $type rankings', error: e, stackTrace: stackTrace);
      rethrow;
    } catch (e, stackTrace) {
      _logger.error('Unexpected error.', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }
}
