part of 'fixtures_bloc.dart';

sealed class FixturesState extends Equatable {
  const FixturesState();

  @override
  List<Object?> get props => [];
}

final class FixturesInitial extends FixturesState {}

class FixturesLoading extends FixturesState {
  const FixturesLoading({required this.loadingDate});
  final DateTime loadingDate;

  @override
  List<Object> get props => [loadingDate];
}

class FixturesFetched extends FixturesState {
  const FixturesFetched({required this.fixturesByDate, this.activeLoadingDate});

  final Map<DateTime, List<MatchByTournamentEntity>> fixturesByDate;

  final DateTime? activeLoadingDate;

  @override
  List<Object?> get props => [fixturesByDate, activeLoadingDate];
}

class FixturesFetchedError extends FixturesState {
  const FixturesFetchedError({required this.failure, required this.failedDate});
  final Failure failure;
  final DateTime failedDate;

  @override
  List<Object> get props => [failure, failedDate];
}
