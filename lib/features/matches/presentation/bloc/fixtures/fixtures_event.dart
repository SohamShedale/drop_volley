part of 'fixtures_bloc.dart';

sealed class FixturesEvent extends Equatable {
  const FixturesEvent();

  @override
  List<Object> get props => [];
}

final class FetchFixtures extends FixturesEvent {
  const FetchFixtures({required this.dateTime});

  final DateTime dateTime;

  @override
  List<Object> get props => [dateTime];
}

final class _LiveFixturesUpdated extends FixturesEvent {
  const _LiveFixturesUpdated(this.matches);

  final List<MatchByTournamentEntity> matches;

  @override
  List<Object> get props => [matches];
}

final class ResumeLiveUpdates extends FixturesEvent {
  const ResumeLiveUpdates();
}

final class PauseLiveUpdates extends FixturesEvent {
  const PauseLiveUpdates();
}
