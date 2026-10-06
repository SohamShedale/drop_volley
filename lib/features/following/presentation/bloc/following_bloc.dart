import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';
import 'package:drop_volley/features/following/domain/usecases/fetch_all_tours_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_following_players_usecase.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'following_event.dart';
part 'following_state.dart';

class FollowingBloc extends Bloc<FollowingEvent, FollowingState> {
  FollowingBloc({required this._getFollowingPlayersUseCase, required this._fetchAllToursUsecase})
    : super(FollowingInitial()) {
    on<ChangeFollowingType>(_onChangeFollowingType);
    on<GetAllPlayers>(_onGetAllPlayers);
    on<GetAllTours>(_onGetAllTours);
  }

  final GetFollowingPlayersUseCase _getFollowingPlayersUseCase;
  final FetchAllToursUsecase _fetchAllToursUsecase;

  Future<void> _onChangeFollowingType(ChangeFollowingType event, Emitter<FollowingState> emit) async {
    emit(FollowingInitial(selectedFollowingType: event.type));

    if (event.type == FollowingType.players) {
      add(const GetAllPlayers());
    } else {
      add(const GetAllTours());
    }
  }

  Future<void> _onGetAllPlayers(GetAllPlayers event, Emitter<FollowingState> emit) async {
    emit(Loading(selectedFollowingType: state.selectedFollowingType));

    final result = await _getFollowingPlayersUseCase();

    switch (result) {
      case Success(:final data):
        emit(FetchedPlayers(players: data, selectedFollowingType: FollowingType.players));
      case FailureResult(:final failure):
        emit(FetchingError(failure: failure, selectedFollowingType: state.selectedFollowingType));
    }
  }

  Future<void> _onGetAllTours(GetAllTours event, Emitter<FollowingState> emit) async {
    emit(Loading(selectedFollowingType: state.selectedFollowingType));
    final result = await _fetchAllToursUsecase();

    switch (result) {
      case Success(:final data):
        emit(FetchedTours(tours: data, selectedFollowingType: FollowingType.tours));
      case FailureResult(:final failure):
        emit(FetchingError(failure: failure, selectedFollowingType: state.selectedFollowingType));
    }
  }
}
