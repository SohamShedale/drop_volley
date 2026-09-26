part of 'fixtures_bloc.dart';

sealed class FixturesState extends Equatable {
  const FixturesState();

  @override
  List<Object> get props => [];
}

final class FixturesInitial extends FixturesState {}
