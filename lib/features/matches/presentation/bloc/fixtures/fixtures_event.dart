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
