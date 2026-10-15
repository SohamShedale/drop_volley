import 'package:equatable/equatable.dart';

class TournamentEntity extends Equatable {
  const TournamentEntity({
    required this.tournamentKey,
    required this.tournamentName,
    required this.eventKey,
    required this.eventType,
    required this.tournamentSurface,
  });

  final int tournamentKey;
  final String tournamentName;
  final int eventKey;
  final String eventType;
  final String tournamentSurface;

  @override
  List<Object?> get props => [tournamentKey, tournamentName, eventKey, eventType, tournamentSurface];
}
