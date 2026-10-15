import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_profile_entity.dart';

abstract interface class PlayerProfileRepository {
  Future<Result<PlayerProfileEntity, Failure>> fetchPlayerProfileDetails(int playerId);
}
