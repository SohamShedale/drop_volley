import 'package:cloud_firestore/cloud_firestore.dart';

class FollowingIdsPageModel {
  const FollowingIdsPageModel({required this.ids, required this.nextCursor});

  final List<int> ids;
  final String? nextCursor;

  factory FollowingIdsPageModel.fromDocuments({
    required List<QueryDocumentSnapshot<Map<String, dynamic>>> documents,
    required int pageSize,
  }) {
    final hasMore = documents.length > pageSize;

    final pageDocuments = documents.take(pageSize).toList();

    final ids = pageDocuments.map((document) {
      final data = document.data();

      final id = data['id'];

      if (id is num) {
        return id.toInt();
      }

      // Fall back to the document ID if the field is absent.
      return int.parse(document.id);
    }).toList();

    return FollowingIdsPageModel(
      ids: ids,
      nextCursor: hasMore && pageDocuments.isNotEmpty ? pageDocuments.last.id : null,
    );
  }
}
