import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drop_volley/core/errors/exceptions.dart';
import 'package:drop_volley/core/firebase/firebase_auth_error_mapper.dart';
import 'package:drop_volley/core/firebase/firebase_collection_names.dart';
import 'package:drop_volley/core/logger/app_logger.dart';
import 'package:drop_volley/core/network/api_client.dart';
import 'package:drop_volley/core/network/api_endpoints.dart';
import 'package:drop_volley/features/following/data/datasource/following_remote_datasource.dart';
import 'package:drop_volley/features/following/data/model/following_ids_page_model.dart';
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

  CollectionReference<Map<String, dynamic>> _followingToursCollection(String userId) {
    return _firestore
        .collection(FirebaseCollectionNames.usersCollection)
        .doc(userId)
        .collection(FirebaseCollectionNames.followingToursCollection);
  }

  CollectionReference<Map<String, dynamic>> _followingPlayersCollection(String userId) {
    return _firestore
        .collection(FirebaseCollectionNames.usersCollection)
        .doc(userId)
        .collection(FirebaseCollectionNames.followingPlayersCollection);
  }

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

  @override
  Future<FollowingIdsPageModel> getFollowingTourIdsPage({
    required String userId,
    String? cursor,
    int limit = 20,
  }) async {
    try {
      if (limit <= 0) {
        throw ArgumentError.value(limit, 'limit', 'Must be greater than zero');
      }

      Query<Map<String, dynamic>> query = _followingToursCollection(
        userId,
      ).orderBy(FieldPath.documentId).limit(limit + 1);

      if (cursor != null) {
        query = query.startAfter([cursor]);
      }

      final snapshot = await query.get();

      return FollowingIdsPageModel.fromDocuments(documents: snapshot.docs, pageSize: limit);
    } on FirebaseAuthException catch (e, stackTrace) {
      _logger.error(e.message ?? e.code, stackTrace: stackTrace);
      throw mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      _logger.error('Failed to fetch followed tournament IDs', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  @override
  Future<FollowingIdsPageModel> getFollowingPlayerIdsPage({
    required String userId,
    String? cursor,
    int limit = 20,
  }) async {
    try {
      if (limit <= 0) {
        throw ArgumentError.value(limit, 'limit', 'Must be greater than zero');
      }

      Query<Map<String, dynamic>> query = _followingPlayersCollection(
        userId,
      ).orderBy(FieldPath.documentId).limit(limit + 1);

      if (cursor != null) {
        query = query.startAfter([cursor]);
      }

      final snapshot = await query.get();

      return FollowingIdsPageModel.fromDocuments(documents: snapshot.docs, pageSize: limit);
    } on FirebaseAuthException catch (e, stackTrace) {
      _logger.error(e.message ?? e.code, stackTrace: stackTrace);
      throw mapFirebaseAuthException(e);
    } catch (e, stackTrace) {
      _logger.error('Failed to fetch followed player IDs', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> followTour({required String userId, required int tourId}) async {
    try {
      await _followingToursCollection(userId).doc(tourId.toString()).set({'id': tourId});

      _logger.info('Followed tournament $tourId');
    } catch (e, stackTrace) {
      _logger.error('Failed to follow tournament $tourId', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> unfollowTour({required String userId, required int tourId}) async {
    try {
      await _followingToursCollection(userId).doc(tourId.toString()).delete();

      _logger.info('Unfollowed tournament $tourId');
    } catch (e, stackTrace) {
      _logger.error('Failed to unfollow tournament $tourId', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> followPlayer({required String userId, required int playerId}) async {
    try {
      await _followingPlayersCollection(userId).doc(playerId.toString()).set({'id': playerId});

      _logger.info('Followed player $playerId');
    } catch (e, stackTrace) {
      _logger.error('Failed to follow player $playerId', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> unfollowPlayer({required String userId, required int playerId}) async {
    try {
      await _followingPlayersCollection(userId).doc(playerId.toString()).delete();

      _logger.info('Unfollowed player $playerId');
    } catch (e, stackTrace) {
      _logger.error('Failed to unfollow player $playerId', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }
}
