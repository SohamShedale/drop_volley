import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/firebase/firebase_auth_error_mapper.dart';
import 'package:drop_volley/core/firebase/firebase_collection_names.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/network/api_endpoints.dart';
import 'package:drop_volley/features/following/data/datasource/following_remote_datasource.dart';
import 'package:drop_volley/features/following/data/model/tournament_response_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FollowingRemoteDatasourceImpl implements FollowingRemoteDatasource {
  FollowingRemoteDatasourceImpl({
    required this._apiClient,
    required this._logger,
    required this._firestore,
    required this._storage,
  });

  final ApiClient _apiClient;
  final AppLogger _logger;
  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;

  final Map<String, String> _urlCache = {};

  @override
  Future<TournamentResponseModel> fetchTours() async {
    try {
      final result = await _apiClient.get<Map<String, dynamic>>(ApiEndpoints.tournaments);

      final response = TournamentResponseModel.fromJson(result);

      if (response.success != 1) {
        throw ServerException();
      }

      _logger.info('Successfully fetched tournaments');
      return response;
    } on AppException catch (e, stackTrace) {
      _logger.error('Failed to fetch tournaments', error: e, stackTrace: stackTrace);
      rethrow;
    } catch (e, stackTrace) {
      _logger.error('Unexpected error.', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  @override
  Future<Map<String, String>> getTourImagePaths() async {
    try {
      final document = await _firestore
          .collection(FirebaseCollectionNames.tourImageCollection)
          .doc(FirebaseCollectionNames.mappingDocument)
          .get();

      final data = document.data();

      if (data == null) {
        return {};
      }

      final images = data['images'];

      if (images is! Map) {
        return {};
      }

      return images.map((key, value) => MapEntry(key.toString(), value.toString()));
    } on FirebaseAuthException catch (e, stackTrace) {
      _logger.error(e.message ?? e.code, stackTrace: stackTrace);
      throw mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      _logger.error('Unexpected error: $e', stackTrace: stackTrace);
      throw const ServerException();
    }
  }

  @override
  Future<String> getTourImageUrl(String imagePath) async {
    try {
      final cachedUrl = _urlCache[imagePath];

      if (cachedUrl != null) {
        return cachedUrl;
      }

      final url = await _storage.ref(imagePath).getDownloadURL();

      _urlCache[imagePath] = url;

      return url;
    } on FirebaseAuthException catch (e, stackTrace) {
      _logger.error(e.message ?? e.code, stackTrace: stackTrace);
      throw mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      _logger.error('Unexpected error: $e', stackTrace: stackTrace);
      throw const ServerException();
    }
  }
}
