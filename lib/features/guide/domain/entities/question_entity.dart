import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:equatable/equatable.dart';

class QuestionEntity extends Equatable {
  const QuestionEntity({
    required this.id,
    required this.question,
    required this.explanation,
    required this.example,
    required this.category,
    required this.youtubeVideoUrl,
  });

  final String id;
  final String question;
  final String explanation;
  final String example;
  final GuideCategory category;
  final String youtubeVideoUrl;

  @override
  List<Object?> get props => [id, question, explanation, example, category, youtubeVideoUrl];
}
