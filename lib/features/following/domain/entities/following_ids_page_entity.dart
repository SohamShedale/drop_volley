import 'package:equatable/equatable.dart';

class FollowingIdsPageEntity extends Equatable {
  const FollowingIdsPageEntity({required this.ids, required this.nextCursor});

  final List<int> ids;
  final String? nextCursor;

  bool get hasMore => nextCursor != null;

  @override
  List<Object?> get props => [ids, nextCursor];
}
