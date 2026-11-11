import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/network/api_endpoints.dart';
import 'package:drop_volley/core/utils/timezone_helper.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_remote_datasource.dart';
import 'package:drop_volley/features/matches/data/models/match_response_model.dart';

class MatchesRemoteDatasourceImpl implements MatchesRemoteDatasource {
  const MatchesRemoteDatasourceImpl({required this._apiClient, required this._logger});

  final AppLogger _logger;
  final ApiClient _apiClient;

  @override
  Future<MatchResponseModel> getFixturesByDate(DateTime date) async {
    try {
      final timezone = await TimezoneHelper.getDeviceTimezone();

      final result = await _apiClient.get<Map<String, dynamic>>(
        ApiEndpoints.fixtures,
        queryParameters: {
          ApiEndpoints.dateStart: date.yyyyMmDd,
          ApiEndpoints.dateStop: date.yyyyMmDd,
          ApiEndpoints.timezone: timezone,
        },
      );
      final response = MatchResponseModel.fromJson(result);

      if (response.success != 1) {
        throw ServerException();
      }

      return response;
    } on AppException catch (e, stackTrace) {
      _logger.error('Failed to fetch fixtures.', error: e, stackTrace: stackTrace);
      rethrow;
    } catch (e, stackTrace) {
      _logger.error('Unexpected error.', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }
}
