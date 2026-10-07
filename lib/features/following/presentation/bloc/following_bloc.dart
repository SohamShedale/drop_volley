import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';
import 'package:drop_volley/features/following/domain/usecases/fetch_all_tours_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_following_players_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_tour_image_paths_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_tour_image_url_usecase.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'following_event.dart';
part 'following_state.dart';

class FollowingBloc extends Bloc<FollowingEvent, FollowingState> {
  FollowingBloc({
    required this._getFollowingPlayersUseCase,
    required this._fetchAllToursUsecase,
    required this._getTourImagePathsUseCase,
    required this._getTourImageUrlUseCase,
  }) : super(FollowingInitial()) {
    on<ChangeFollowingType>(_onChangeFollowingType);
    on<GetAllPlayers>(_onGetAllPlayers);
    on<GetAllTours>(_onGetAllTours);
    on<SearchPlayer>(_onSearchPlayer);
    on<SearchTour>(_onSearchTour);
    on<LoadTourImage>(_onLoadTourImage);
  }

  final GetFollowingPlayersUseCase _getFollowingPlayersUseCase;
  final FetchAllToursUsecase _fetchAllToursUsecase;
  final GetTourImagePathsUseCase _getTourImagePathsUseCase;
  final GetTourImageUrlUseCase _getTourImageUrlUseCase;

  List<RankingsEntity> _allPlayers = [];
  List<TournamentEntity> _allTours = [];
  Map<String, String> _tourImagePaths = {};
  final Map<String, String> _tourImageUrls = {};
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

        final imageResult = await _getTourImagePathsUseCase();
        switch (imageResult) {
          case Success(:final data):
            _tourImagePaths = data;
            _filterToursAndEmit(emit);

          case FailureResult(:final failure):
            emit(FetchingError(failure: failure, selectedFollowingType: FollowingType.tours));
        }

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

  Future<void> _onLoadTourImage(LoadTourImage event, Emitter<FollowingState> emit) async {
    if (_tourImageUrls.containsKey(event.tourId)) return;

    final imagePath = _tourImagePaths[event.tourId];

    if (imagePath == null || imagePath.isEmpty) return;

    final result = await _getTourImageUrlUseCase(imagePath);

    switch (result) {
      case Success(:final data):
        _tourImageUrls[event.tourId] = data;
        _filterToursAndEmit(emit);

      case FailureResult():
        return;
    }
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

    emit(
      FetchedTours(
        tours: filtered,
        tourImagePaths: _tourImagePaths,
        tourImageUrls: _tourImageUrls,
        selectedFollowingType: FollowingType.tours,
      ),
    );
  }
}
