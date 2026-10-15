import 'package:equatable/equatable.dart';

class FollowingPreferencesEntity extends Equatable {
  const FollowingPreferencesEntity({required this.tourIds, required this.playerIds});

  final Set<int> tourIds;
  final Set<int> playerIds;

  @override
  List<Object?> get props => [tourIds, playerIds];
}
