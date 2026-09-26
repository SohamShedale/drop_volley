import 'package:drop_volley/features/matches/data/models/match_response_model.dart';

abstract interface class MatchesLocalDatasource {
  Future<MatchResponseModel?> getFixturesByDate(DateTime date);

  Future<void> saveFixturesByDate({required DateTime date, required MatchResponseModel response});

  Future<void> clearFixtures();
}
