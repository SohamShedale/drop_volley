import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/features/matches/data/mapper/point_by_point_model_mapper.dart';
import 'package:drop_volley/features/matches/data/mapper/statistic_model_mapper.dart';
import 'package:drop_volley/features/matches/data/models/match_model.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/player_entity.dart';

extension MatchModelMapper on MatchModel {
  MatchEntity toEntity() {
    final (isScheduled, scheduledTime) = getScheduledStatus;
    final (gameScoreA, gameScoreB) = currentGameScores;

    return MatchEntity(
      tournamentId: tournamentKey,
      matchId: eventKey,
      isLive: getLiveStatus,
      eventStatus: eventStatus,
      isScheduled: isScheduled,
      scheduledTime: scheduledTime,
      scheduledDate: getScheduledDate,
      tournamentRound: tournamentRoundStatus,
      playerA: PlayerEntity(
        playerId: firstPlayerKey,
        name: eventFirstPlayer,
        photoUrl: eventFirstPlayerLogo,
        scores: scores.map((e) => e.scoreFirst).toList(),
        currentGameScore: getLiveStatus ? gameScoreA : null,
        isServing: eventServe == 'First Player',
        isWinner: (eventWinner == null) ? null : (eventWinner == 'First Player'),
      ),
      playerB: PlayerEntity(
        playerId: secondPlayerKey,
        name: eventSecondPlayer,
        photoUrl: eventSecondPlayerLogo,
        scores: scores.map((e) => e.scoreSecond).toList(),
        currentGameScore: getLiveStatus ? gameScoreB : null,
        isServing: eventServe == 'Second Player',
        isWinner: (eventWinner == null) ? null : (eventWinner == 'Second Player'),
      ),
      pointByPoint: pointByPoint.map((point) => point.toEntity()).toList(),
      statistics: statistics.map((stat) => stat.toEntity()).toList(),
    );
  }

  bool get getLiveStatus {
    if (int.tryParse(eventLive) == 1) {
      return true;
    }
    return false;
  }

  (bool, String?) get getScheduledStatus {
    if (eventTime.isNotEmpty) {
      return (true, eventTime);
    }
    return (false, null);
  }

  String? get getScheduledDate {
    return eventDate.yyyyMmDd;
  }

  (String?, String?) get currentGameScores {
    if (eventGameResult.isEmpty) {
      return (null, null);
    }

    final values = eventGameResult.split(' - ');

    if (values.length != 2) {
      return (null, null);
    }

    return (values[0], values[1]);
  }

  String get tournamentRoundStatus {
    if (eventQualification == 'true') return 'Qualification';

    if (tournamentRound == null || tournamentRound!.isEmpty) return '';

    final round = tournamentRound!.toLowerCase();

    if (round.contains('1/64')) return 'Round of 128';
    if (round.contains('1/32')) return 'Round of 64';
    if (round.contains('1/16')) return 'Round of 32';
    if (round.contains('1/8')) return 'Round of 16';
    if (round.contains('quarter-finals')) return 'Quarter-finals';
    if (round.contains('semi-finals')) return 'Semi-finals';
    if (round.contains('Final')) return 'Final';

    return '';
  }
}
