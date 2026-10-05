part of 'rankings_bloc.dart';

sealed class RankingsState extends Equatable {
  const RankingsState();

  @override
  List<Object> get props => [];
}

final class RankingsInitial extends RankingsState {
  const RankingsInitial();
}

final class RankingsLoading extends RankingsState {
  const RankingsLoading();
}

final class RankingsFetched extends RankingsState {
  const RankingsFetched({required this.rankings});

  final List<RankingsEntity> rankings;

  @override
  List<Object> get props => [rankings];
}

final class RankingsFetchError extends RankingsState {
  const RankingsFetchError({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}
