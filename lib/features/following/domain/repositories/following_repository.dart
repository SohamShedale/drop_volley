import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/entities/following_tours_and_players_entity.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';

abstract interface class FollowingRepository {
  Future<Result<List<TournamentEntity>, Failure>> fetchAllTours();

  Future<Result<Map<String, String>, Failure>> getTourImagePaths();

  Future<Result<String, Failure>> getTourImageUrl(String imagePath);

  Future<Result<FollowingToursAndPlayersEntity, Failure>> getFollowingToursAndPlayers();

  Future<Result<void, Failure>> followTour(int tourId);

  Future<Result<void, Failure>> unfollowTour(int tourId);

  Future<Result<void, Failure>> followPlayer(int playerId);

  Future<Result<void, Failure>> unfollowPlayer(int playerId);
}
