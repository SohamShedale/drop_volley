import 'package:drop_volley/features/matches/data/models/cached_fixture_model.dart';
import 'package:drop_volley/features/matches/data/models/match_response_model.dart';

abstract interface class MatchesLocalDatasource {
  Future<CachedFixtureModel?> getFixturesByDate(DateTime date);

  Future<void> saveFixturesByDate({required DateTime date, required MatchResponseModel response});

  Future<void> removeExpiredFixtures();

  Future<void> clearFixtures();
}
