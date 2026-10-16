import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_profile_entity.dart';
import 'package:drop_volley/features/player-profile/domain/usecases/fetch_player_profile_details_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'player_profile_details_event.dart';
part 'player_profile_details_state.dart';

class PlayerProfileDetailsBloc extends Bloc<PlayerProfileDetailsEvent, PlayerProfileDetailsState> {
  PlayerProfileDetailsBloc({required this._fetchDetailsUsecase}) : super(PlayerProfileDetailsInitial()) {
    on<FetchPlayerProfile>(_onFetchPlayerProfile);
  }
  final FetchPlayerProfileDetailsUsecase _fetchDetailsUsecase;

  Future<void> _onFetchPlayerProfile(FetchPlayerProfile event, Emitter<PlayerProfileDetailsState> emit) async {
    emit(const LoadingPlayerDetails());

    final result = await _fetchDetailsUsecase(event.playerId);

    switch (result) {
      case Success(:final data):
        emit(FetchedPlayerDetails(playerDetails: data));

      case FailureResult(:final failure):
        emit(FetchedDetailsFailure(failure: failure));
    }
  }
}
