part of 'match_details_bloc.dart';

sealed class MatchDetailsEvent extends Equatable {
  const MatchDetailsEvent();

  @override
  List<Object> get props => [];
}

final class InitializeMatchDetails extends MatchDetailsEvent {
  const InitializeMatchDetails(this.match);

  final MatchEntity match;

  @override
  List<Object> get props => [match];
}

final class _LiveMatchUpdated extends MatchDetailsEvent {
  const _LiveMatchUpdated(this.match);

  final MatchEntity match;

  @override
  List<Object> get props => [match];
}
