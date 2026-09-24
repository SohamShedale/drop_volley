import 'package:equatable/equatable.dart';

class MatchPlayerEntity extends Equatable {
  const MatchPlayerEntity({
    this.photoUrl =
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRX6qTlGh05v5CAcxJGH8DmRcQPpmqjkbcs2rjlRPxJNwPnzUKUbqvP0kI&s=10',
    required this.name,
    this.rank,
    this.scores = const [],
    this.isServing = false,
  });

  final String photoUrl;
  final String name;
  final int? rank;
  final List<String> scores;
  final bool isServing;

  @override
  List<Object?> get props => [photoUrl, name, rank, scores, isServing];
}
