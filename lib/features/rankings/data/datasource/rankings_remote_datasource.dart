import 'package:drop_volley/features/rankings/data/models/rankings_response_model.dart';

abstract interface class RankingsRemoteDatasource {
  Future<RankingsResponseModel> fetchRankings(String type);
}
