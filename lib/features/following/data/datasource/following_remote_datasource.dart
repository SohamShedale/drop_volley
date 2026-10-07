import 'package:drop_volley/features/following/data/model/tournament_response_model.dart';

abstract interface class FollowingRemoteDatasource {
  Future<TournamentResponseModel> fetchTours();

  Future<Map<String, String>> getTourImagePaths();

  Future<String> getTourImageUrl(String imagePath);
}
