import 'package:drop_volley/features/following/data/model/following_ids_page_model.dart';
import 'package:drop_volley/features/following/domain/entities/following_ids_page_entity.dart';

extension FollowingIdsPageModelMapper on FollowingIdsPageModel {
  FollowingIdsPageEntity toEntity() {
    return FollowingIdsPageEntity(ids: ids, nextCursor: nextCursor);
  }
}
