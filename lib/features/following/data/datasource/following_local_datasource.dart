import 'package:drop_volley/features/following/data/model/tournament_model.dart';

abstract interface class FollowingLocalDatasource {
  Future<List<TournamentModel>?> getAllTours();

  Future<void> saveAllTours(List<TournamentModel> tours);

  Future<void> delete();
}
