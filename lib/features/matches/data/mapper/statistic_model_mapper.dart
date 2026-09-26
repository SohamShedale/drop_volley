import 'package:drop_volley/features/matches/data/models/statistic_model.dart';
import 'package:drop_volley/features/matches/domain/entities/statistics_entity.dart';

extension StatisticModelMapper on StatisticModel {
  StatisticsEntity toEntity() {
    return StatisticsEntity(
      playerId: playerKey,
      period: statPeriod,
      type: statType,
      name: statName,
      value: statValue,
      won: statWon?.toString(),
      total: statTotal?.toString(),
    );
  }
}
