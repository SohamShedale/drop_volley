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
    on<SearchPlayer>(_onSearchPlayer);
    on<SearchTour>(_onSearchTour);
  }

  final GetFollowingPlayersUseCase _getFollowingPlayersUseCase;
  final FetchAllToursUsecase _fetchAllToursUsecase;

  List<RankingsEntity> _allPlayers = [];
  List<TournamentEntity> _allTours = [];
  String _searchPlayerQuery = '';
  String _searchTourQuery = '';

  Future<void> _onChangeFollowingType(ChangeFollowingType event, Emitter<FollowingState> emit) async {
    emit(FollowingInitial(selectedFollowingType: event.type));

    if (event.type == FollowingType.players) {
      add(const GetAllPlayers());
    } else {
      add(const GetAllTours());
    }
  }

  Future<void> _onGetAllPlayers(GetAllPlayers event, Emitter<FollowingState> emit) async {
    emit(Loading(selectedFollowingType: FollowingType.players));

    final result = await _getFollowingPlayersUseCase();

    switch (result) {
      case Success(:final data):
        _allPlayers = data;
        _filterPlayersAndEmit(emit);
      case FailureResult(:final failure):
        emit(FetchingError(failure: failure, selectedFollowingType: FollowingType.players));
    }
  }

  Future<void> _onGetAllTours(GetAllTours event, Emitter<FollowingState> emit) async {
    emit(Loading(selectedFollowingType: FollowingType.tours));
    final result = await _fetchAllToursUsecase();

    switch (result) {
      case Success(:final data):
        _allTours = data;
        _filterToursAndEmit(emit);
      case FailureResult(:final failure):
        emit(FetchingError(failure: failure, selectedFollowingType: FollowingType.tours));
    }
  }

  Future<void> _onSearchPlayer(SearchPlayer event, Emitter<FollowingState> emit) async {
    _searchPlayerQuery = event.query.trim().toLowerCase();
    _filterPlayersAndEmit(emit);
  }

  Future<void> _onSearchTour(SearchTour event, Emitter<FollowingState> emit) async {
    _searchTourQuery = event.query.trim().toLowerCase();
    _filterToursAndEmit(emit);
  }

  void _filterPlayersAndEmit(Emitter<FollowingState> emit) {
    final filtered = _searchPlayerQuery.isEmpty
        ? _allPlayers
        : _allPlayers.where((player) {
            final playerName = player.playerName.toLowerCase();
            return playerName.contains(_searchPlayerQuery);
          }).toList();

    emit(FetchedPlayers(players: filtered, selectedFollowingType: FollowingType.players));
  }

  void _filterToursAndEmit(Emitter<FollowingState> emit) {
    final filtered = _searchTourQuery.isEmpty
        ? _allTours
        : _allTours.where((tour) {
            final tourName = tour.tournamentName.toLowerCase();
            final eventType = tour.eventType.toLowerCase();
            final surface = tour.tournamentSurface.toLowerCase();
            return tourName.contains(_searchTourQuery) ||
                eventType.contains(_searchTourQuery) ||
                surface.contains(_searchTourQuery);
          }).toList();

    emit(FetchedTours(tours: filtered, selectedFollowingType: FollowingType.tours));
  }
}
