import 'package:drop_volley/features/matches/data/models/match_response_model.dart';

abstract interface class MatchesRemoteDatasource {
  Future<MatchResponseModel> getFixturesByDate(DateTime date);
}
