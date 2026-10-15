import 'package:drop_volley/features/player-profile/data/models/player_profile_response_model.dart';

abstract interface class PlayerProfileRemoteDatasource {
  Future<PlayerProfileResponseModel> fetchPlayerProfileDetails(int playerId);
}
