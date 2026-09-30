import 'package:drop_volley/features/matches/data/models/match_response_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'cached_fixture_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CachedFixtureModel {
  const CachedFixtureModel({required this.cachedAt, required this.response});

  final DateTime cachedAt;
  final MatchResponseModel response;

  factory CachedFixtureModel.fromJson(Map<String, dynamic> json) => _$CachedFixtureModelFromJson(json);

  Map<String, dynamic> toJson() => _$CachedFixtureModelToJson(this);
}
