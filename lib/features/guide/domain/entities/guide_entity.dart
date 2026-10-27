import 'package:drop_volley/features/guide/domain/entities/question_entity.dart';
import 'package:equatable/equatable.dart';

class GuideEntity extends Equatable {
  const GuideEntity({required this.questions});

  final List<QuestionEntity> questions;

  @override
  List<Object?> get props => [questions];
}
