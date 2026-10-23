import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/firebase/firebase_collection_names.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/features/guide/data/datasources/guide_remote_datasource.dart';
import 'package:drop_volley/features/guide/data/models/guide_model.dart';
import 'package:drop_volley/features/guide/data/models/question_model.dart';

class GuideRemoteDatasourceImpl implements GuideRemoteDatasource {
  const GuideRemoteDatasourceImpl({required this._logger, required this._firestore});

  final AppLogger _logger;
  final FirebaseFirestore _firestore;

  @override
  Future<GuideModel> fetchTennisGuide() async {
    try {
      final querySnapshot = await _firestore.collection(FirebaseCollectionNames.guideCollection).get();

      final questions = querySnapshot.docs.map((doc) {
        return QuestionModel.fromFirestore(doc.data(), documentId: doc.id);
      }).toList();

      _logger.info('Successfully fetched tennis guide');
      return GuideModel(guide: questions);
    } on AppException catch (e, stackTrace) {
      _logger.error('Failed to fetch guide', error: e, stackTrace: stackTrace);
      rethrow;
    } catch (e, stackTrace) {
      _logger.error('Unexpected error in fetching guide', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }
}
