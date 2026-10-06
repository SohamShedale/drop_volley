import 'package:equatable/equatable.dart';

class TournamentEntity extends Equatable {
  const TournamentEntity({
    required this.tournamentKey,
    required this.tournamentName,
    required this.eventKey,
    required this.eventName,
    required this.tournamentSurface,
  });

  final int tournamentKey;
  final String tournamentName;
  final int eventKey;
  final String eventName;
  final String tournamentSurface;

  @override
  List<Object?> get props => [tournamentKey, tournamentName, eventKey, eventName, tournamentSurface];
}
