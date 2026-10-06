import 'package:drop_volley/features/following/data/model/tournament_response_model.dart';

abstract interface class FollowingRemoteDatasource {
  Future<TournamentResponseModel> fetchTours();
}
