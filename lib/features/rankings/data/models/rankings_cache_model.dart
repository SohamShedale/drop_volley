import 'package:drop_volley/features/rankings/data/models/rankings_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rankings_cache_model.g.dart';

@JsonSerializable()
class RankingsCacheModel {
  const RankingsCacheModel({required this.cachedAt, required this.rankings});

  final DateTime cachedAt;
  final List<RankingsModel> rankings;

  factory RankingsCacheModel.fromJson(Map<String, dynamic> json) => _$RankingsCacheModelFromJson(json);

  Map<String, dynamic> toJson() => _$RankingsCacheModelToJson(this);
}
