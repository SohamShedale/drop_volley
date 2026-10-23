import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/features/guide/data/models/question_model.dart';
import 'package:drop_volley/features/guide/domain/entities/question_entity.dart';

extension QuestionModelMapper on QuestionModel {
  QuestionEntity toEntity() {
    return QuestionEntity(
      id: id,
      question: question,
      explanation: explanation,
      example: example,
      category: toGuideCategory,
      youtubeVideoUrl: youtubeVideoUrl,
    );
  }

  GuideCategory get toGuideCategory {
    return GuideCategory.values.byName(category.toLowerCase());
  }
}
