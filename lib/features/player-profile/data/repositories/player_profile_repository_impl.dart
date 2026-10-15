import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/core/network/safe_call.dart';
import 'package:drop_volley/features/player-profile/data/datasource/player_profile_remote_datasource.dart';
import 'package:drop_volley/features/player-profile/data/mapper/player_profile_model_mapper.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_profile_entity.dart';
import 'package:drop_volley/features/player-profile/domain/repository/player_profile_repository.dart';

class PlayerProfileRepositoryImpl implements PlayerProfileRepository {
  const PlayerProfileRepositoryImpl({required this._remoteDatasource});

  final PlayerProfileRemoteDatasource _remoteDatasource;

  @override
  Future<Result<PlayerProfileEntity, Failure>> fetchPlayerProfileDetails(int playerId) {
    return safeCall(() async {
      final response = await _remoteDatasource.fetchPlayerProfileDetails(playerId);

      final result = response.result ?? [];

      final playerProfile = result.first.toEntity();

      return playerProfile;
    });
  }
}
