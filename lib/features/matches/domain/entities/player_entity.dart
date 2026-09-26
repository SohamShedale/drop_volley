import 'package:equatable/equatable.dart';

class PlayerEntity extends Equatable {
  const PlayerEntity({
    required this.playerId,
    this.photoUrl,
    required this.name,
    this.rank,
    this.scores = const [],
    this.isServing = false,
    this.isWinner,
  });

  final int playerId;
  final String? photoUrl;
  final String name;
  final int? rank;
  final List<String> scores;
  final bool isServing;
  final bool? isWinner;

  @override
  List<Object?> get props => [playerId, photoUrl, name, rank, scores, isServing, isWinner];
}
