import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:equatable/equatable.dart';

class MatchByTournamentEntity extends Equatable {
  const MatchByTournamentEntity({
    required this.tournamentId,
    required this.tournamentName,
    required this.tournamentType,
    required this.matches,
  });

  final String tournamentId;
  final String tournamentName;
  final String tournamentType;
  final List<MatchEntity> matches;

  @override
  List<Object?> get props => [tournamentId, tournamentName, tournamentType, matches];
}
