import 'package:equatable/equatable.dart';

class StatisticsEntity extends Equatable {
  const StatisticsEntity({
    required this.playerId,
    required this.period,
    required this.type,
    required this.name,
    this.value,
    this.won,
    this.total,
  });

  final int playerId;
  final String period;
  final String type;
  final String name;
  final String? value;
  final int? won;
  final int? total;

  @override
  List<Object?> get props => [playerId, period, type, name, value, won, total];
}
