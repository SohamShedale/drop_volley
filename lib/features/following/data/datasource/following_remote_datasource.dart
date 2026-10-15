import 'package:drop_volley/features/following/data/model/following_ids_page_model.dart';
import 'package:drop_volley/features/following/data/model/tournament_response_model.dart';

abstract interface class FollowingRemoteDatasource {
  Future<TournamentResponseModel> fetchTours();

  Future<Map<String, String>> getTourImagePaths();

  Future<String> getTourImageUrl(String imagePath);

  Future<FollowingIdsPageModel> getFollowingTourIdsPage({required String userId, String? cursor, int limit = 20});

  Future<FollowingIdsPageModel> getFollowingPlayerIdsPage({required String userId, String? cursor, int limit = 20});

  Future<void> followTour({required String userId, required int tourId});

  Future<void> unfollowTour({required String userId, required int tourId});

  Future<void> followPlayer({required String userId, required int playerId});

  Future<void> unfollowPlayer({required String userId, required int playerId});
}
