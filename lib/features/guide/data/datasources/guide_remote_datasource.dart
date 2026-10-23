import 'package:drop_volley/features/guide/data/models/guide_model.dart';

abstract interface class GuideRemoteDatasource {
  Future<GuideModel> fetchTennisGuide();
}
