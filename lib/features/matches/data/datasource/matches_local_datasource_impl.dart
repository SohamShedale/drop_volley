import 'dart:convert';

import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/storage/app_hive_storage.dart';
import 'package:drop_volley/core/storage/hive_boxes.dart';
import 'package:drop_volley/features/matches/data/datasource/matches_local_datasource.dart';
import 'package:drop_volley/features/matches/data/models/cached_fixture_model.dart';
import 'package:drop_volley/features/matches/data/models/match_response_model.dart';

class MatchesLocalDatasourceImpl implements MatchesLocalDatasource {
  const MatchesLocalDatasourceImpl(this._storage);

  final AppHiveStorage _storage;

  static const _cacheDays = 30;

  @override
  Future<CachedFixtureModel?> getFixturesByDate(DateTime date) async {
    final cached = await _storage.read<String>(boxName: HiveBoxes.fixtures, key: date.yyyyMmDd);

    if (cached == null) {
      return null;
    }

    try {
      return CachedFixtureModel.fromJson(jsonDecode(cached) as Map<String, dynamic>);
    } catch (_) {
      await _storage.delete(boxName: HiveBoxes.fixtures, key: date.yyyyMmDd);
      return null;
    }
  }

  @override
  Future<void> saveFixturesByDate({required DateTime date, required MatchResponseModel response}) async {
    final cache = CachedFixtureModel(cachedAt: DateTime.now(), response: response);

    await _storage.write<String>(boxName: HiveBoxes.fixtures, key: date.yyyyMmDd, value: jsonEncode(cache.toJson()));
  }

  @override
  Future<void> removeExpiredFixtures() async {
    final box = await _storage.getOpenBox(HiveBoxes.fixtures);

    final today = DateTime.now();

    for (final key in box.keys.cast<String>()) {
      final date = DateTime.parse(key);

      if (today.difference(date).inDays > _cacheDays) {
        await box.delete(key);
      }
    }
  }

  @override
  Future<void> clearFixtures() async {
    await _storage.clearBox(boxName: HiveBoxes.fixtures);
  }
}
