import 'package:drop_volley/features/guide/domain/entities/question_entity.dart';
import 'package:equatable/equatable.dart';

class GuideEntity extends Equatable {
  const GuideEntity({required this.guide});

  final List<QuestionEntity> guide;

  @override
  List<Object?> get props => [guide];
}
