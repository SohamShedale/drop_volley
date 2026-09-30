part of 'fixtures_bloc.dart';

sealed class FixturesState extends Equatable {
  const FixturesState();

  @override
  List<Object> get props => [];
}

final class FixturesInitial extends FixturesState {}

final class FixturesLoading extends FixturesState {}

final class FixturesFetched extends FixturesState {
  const FixturesFetched({required this.matches});

  final List<MatchByTournamentEntity> matches;

  @override
  List<Object> get props => [matches];
}

final class FixturesFetchedError extends FixturesState {
  const FixturesFetchedError({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}
