import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/core/storage/hive_boxes.dart';
import 'package:drop_volley/features/following/data/datasource/following_local_datasource.dart';
import 'package:drop_volley/features/following/data/model/tournament_model.dart';

class FollowingLocalDatasourceImpl implements FollowingLocalDatasource {
  const FollowingLocalDatasourceImpl({required this._storage, required this._logger});

  final AppHiveStorage _storage;
  final AppLogger _logger;

  @override
  Future<List<TournamentModel>?> getAllTours() async {
    try {
      final raw = await _storage.read<dynamic>(boxName: HiveBoxes.tours, key: HiveBoxes.toursList);

      if (raw == null) {
        return null;
      }

      if (raw is! List) {
        _logger.error('Invalid cached tours data. Expected List, got ${raw.runtimeType}');
        return null;
      }

      final rawList = List<dynamic>.from(raw);

      final tours = rawList.map((item) {
        final json = Map<String, dynamic>.from(item as Map);
        return TournamentModel.fromJson(json);
      }).toList();

      _logger.info('Successfully get all tours list from local storage');

      return tours;
    } catch (e, stackTrace) {
      _logger.error('Failed to get all tours list from local storage', error: e, stackTrace: stackTrace);
      return null;
    }
  }

  @override
  Future<void> saveAllTours(List<TournamentModel> tours) async {
    try {
      final jsonList = tours.map((tour) => tour.toJson()).toList();

      await _storage.write(boxName: HiveBoxes.tours, key: HiveBoxes.toursList, value: jsonList);

      _logger.info('Successfully saved all tours list in local storage');
    } catch (e, stackTrace) {
      _logger.error('Failed to save all tours list in local storage', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> delete() async {
    try {
      await _storage.delete(boxName: HiveBoxes.tours, key: HiveBoxes.toursList);
      _logger.info('Successfully deleted ${HiveBoxes.tours} - ${HiveBoxes.toursList} from local storage');
    } catch (e, stackTrace) {
      _logger.error('Failed to delete all tours list from local storage', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }
}
