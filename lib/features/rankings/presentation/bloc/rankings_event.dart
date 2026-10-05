part of 'rankings_bloc.dart';

sealed class RankingsEvent extends Equatable {
  const RankingsEvent();

  @override
  List<Object> get props => [];
}

final class FetchRankings extends RankingsEvent {
  const FetchRankings({required this.eventType});

  final EventType eventType;

  @override
  List<Object> get props => [eventType];
}
