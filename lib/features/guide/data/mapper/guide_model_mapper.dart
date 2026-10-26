import 'package:drop_volley/features/guide/data/mapper/question_model_mapper.dart';
import 'package:drop_volley/features/guide/data/models/guide_model.dart';
import 'package:drop_volley/features/guide/domain/entities/guide_entity.dart';

extension GuideModelMapper on GuideModel {
  GuideEntity toEntity() {
    return GuideEntity(questions: guide.map((model) => model.toEntity()).toList());
  }
}
