import 'package:json_annotation/json_annotation.dart';

part 'tournament_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TournamentModel {
  const TournamentModel({
    required this.tournamentKey,
    required this.tournamentName,
    required this.eventTypeKey,
    required this.eventTypeType,
    required this.tournamentSourface,
  });

  @JsonKey(name: 'tournament_key')
  final int tournamentKey;

  @JsonKey(name: 'tournament_name')
  final String tournamentName;

  @JsonKey(name: 'event_type_key')
  final int eventTypeKey;

  @JsonKey(name: 'event_type_type')
  final String eventTypeType;

  @JsonKey(name: 'tournament_sourface')
  final String tournamentSourface;

  factory TournamentModel.fromJson(Map<String, dynamic> json) => _$TournamentModelFromJson(json);

  Map<String, dynamic> toJson() => _$TournamentModelToJson(this);
}
