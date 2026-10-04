part of 'match_details_bloc.dart';

sealed class MatchDetailsState extends Equatable {
  const MatchDetailsState();

  @override
  List<Object?> get props => [];
}

final class MatchDetailsInitial extends MatchDetailsState {}

final class MatchDetailsLoaded extends MatchDetailsState {
  const MatchDetailsLoaded(this.match);

  final MatchEntity match;

  @override
  List<Object?> get props => [match];
}
