import 'package:drop_volley/features/matches/data/mapper/point_by_point_model_mapper.dart';
import 'package:drop_volley/features/matches/data/mapper/statistic_model_mapper.dart';
import 'package:drop_volley/features/matches/data/models/match_model.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/player_entity.dart';

extension MatchModelMapper on MatchModel {
  MatchEntity toEntity() {
    return MatchEntity(
      matchId: eventKey,
      matchStatus: _matchStatus,
      playerA: PlayerEntity(
        playerId: firstPlayerKey,
        name: eventFirstPlayer,
        photoUrl: eventFirstPlayerLogo,
        scores: scores.map((e) => e.scoreFirst).toList(),
        isServing: eventServe == 'First Player',
        isWinner: eventWinner == 'First Player',
      ),
      playerB: PlayerEntity(
        playerId: secondPlayerKey,
        name: eventSecondPlayer,
        photoUrl: eventSecondPlayerLogo,
        scores: scores.map((e) => e.scoreSecond).toList(),
        isServing: eventServe == 'Second Player',
        isWinner: eventWinner == 'Second Player',
      ),
      pointByPoint: pointByPoint.map((point) => point.toEntity()).toList(),
      statistics: statistics.map((stat) => stat.toEntity()).toList(),
    );
  }

  String get _matchStatus {
    if (int.tryParse(eventLive) == 1) {
      // TODO: send locale from context
      return 'Live'.toUpperCase();
    } else if (eventStatus.isNotEmpty) {
      return eventStatus;
    } else if (eventTime.isNotEmpty) {
      return eventTime;
    }
    return '';
  }
}
