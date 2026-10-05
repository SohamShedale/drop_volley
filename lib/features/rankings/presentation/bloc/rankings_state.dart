part of 'rankings_bloc.dart';

sealed class RankingsState extends Equatable {
  const RankingsState({this.selectedEventType = EventType.atp});

  final EventType selectedEventType;

  @override
  List<Object?> get props => [selectedEventType];
}

final class RankingsInitial extends RankingsState {
  const RankingsInitial({super.selectedEventType});
}

final class RankingsLoading extends RankingsState {
  const RankingsLoading({super.selectedEventType});
}

final class RankingsFetched extends RankingsState {
  const RankingsFetched({required this.rankings, super.selectedEventType});

  final List<RankingsEntity> rankings;

  @override
  List<Object> get props => [rankings, selectedEventType];
}

final class RankingsFetchError extends RankingsState {
  const RankingsFetchError({required this.failure, super.selectedEventType});

  final Failure failure;

  @override
  List<Object> get props => [failure, selectedEventType];
}
