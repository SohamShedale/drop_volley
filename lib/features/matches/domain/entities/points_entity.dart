import 'package:equatable/equatable.dart';

class PointsEntity extends Equatable {
  const PointsEntity({required this.pointNumber, required this.score, this.breakPoint, this.setPoint, this.matchPoint});

  final String pointNumber;
  final String score;
  final String? breakPoint;
  final String? setPoint;
  final String? matchPoint;

  @override
  List<Object?> get props => [pointNumber, score, breakPoint, setPoint, matchPoint];
}
