import 'package:drop_volley/features/player-profile/data/models/player_stats_model.dart';
import 'package:drop_volley/features/player-profile/data/models/player_tournaments_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'player_profile_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PlayerProfileModel {
  const PlayerProfileModel({
    required this.playerKey,
    required this.playerName,
    required this.playerFullName,
    required this.playerCountry,
    required this.playerBday,
    required this.playerLogo,
    this.stats = const [],
    this.tournaments = const [],
  });

  @JsonKey(name: 'player_key')
  final int playerKey;

  @JsonKey(name: 'player_name')
  final String playerName;

  @JsonKey(name: 'player_full_name')
  final String playerFullName;

  @JsonKey(name: 'player_country')
  final String playerCountry;

  @JsonKey(name: 'player_bday')
  final String playerBday;

  @JsonKey(name: 'player_logo')
  final String playerLogo;

  @JsonKey(name: 'stats', defaultValue: [])
  final List<PlayerStatsModel> stats;

  @JsonKey(name: 'tournaments', defaultValue: [])
  final List<PlayerTournamentsModel> tournaments;

  factory PlayerProfileModel.fromJson(Map<String, dynamic> json) => _$PlayerProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlayerProfileModelToJson(this);
}
