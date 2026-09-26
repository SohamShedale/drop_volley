import 'dart:convert';

import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/core/storage/hive_boxes.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_local_datasource.dart';
import 'package:drop_volley/features/matches/data/models/match_response_model.dart';

class MatchesLocalDatasourceImpl implements MatchesLocalDatasource {
  const MatchesLocalDatasourceImpl(this._storage);

  final AppHiveStorage _storage;

  @override
  Future<MatchResponseModel?> getFixturesByDate(DateTime date) async {
    final cached = await _storage.read<String>(boxName: HiveBoxes.fixtures, key: date.yyyyMmDd);

    if (cached == null) {
      return null;
    }

    return MatchResponseModel.fromJson(jsonDecode(cached) as Map<String, dynamic>);
  }

  @override
  Future<void> saveFixturesByDate({required DateTime date, required MatchResponseModel response}) async {
    await _storage.write(boxName: HiveBoxes.fixtures, key: date.yyyyMmDd, value: jsonEncode(response.toJson()));
  }

  @override
  Future<void> clearFixtures() async {
    await _storage.clearBox(boxName: HiveBoxes.fixtures);
  }
}
