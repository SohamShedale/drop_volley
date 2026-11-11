import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';
import 'package:drop_volley/features/following/domain/usecases/fetch_all_tours_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/follow_player_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/follow_tour_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_following_players_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_tour_image_paths_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_tour_image_url_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/load_following_preferences_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/unfollow_player_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/unfollow_tour_usecase.dart';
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
    required this._followTourUsecase,
    required this._unfollowTourUsecase,
    required this._followPlayerUsecase,
    required this._unfollowPlayerUsecase,
    required this._loadFollowingPreferencesUseCase,
  }) : super(FollowingInitial()) {
    on<ChangeFollowingType>(_onChangeFollowingType);
    on<GetAllPlayers>(_onGetAllPlayers);
    on<GetAllTours>(_onGetAllTours);
    on<SearchPlayer>(_onSearchPlayer);
    on<SearchTour>(_onSearchTour);
    on<LoadTourImage>(_onLoadTourImage);
    on<LoadFollowingPreferences>(_onLoadFollowingPreferences);
    on<ClearFollowingPreferences>(_onClearFollowingPreferences);
    on<FollowTourRequested>(_onFollowTour);
    on<UnfollowTourRequested>(_onUnfollowTour);
    on<FollowPlayerRequested>(_onFollowPlayer);
    on<UnfollowPlayerRequested>(_onUnfollowPlayer);
  }

  final GetFollowingPlayersUseCase _getFollowingPlayersUseCase;
  final FetchAllToursUsecase _fetchAllToursUsecase;
  final GetTourImagePathsUseCase _getTourImagePathsUseCase;
  final GetTourImageUrlUseCase _getTourImageUrlUseCase;
  final FollowTourUsecase _followTourUsecase;
  final UnfollowTourUsecase _unfollowTourUsecase;
  final FollowPlayerUsecase _followPlayerUsecase;
  final UnfollowPlayerUsecase _unfollowPlayerUsecase;
  final LoadFollowingPreferencesUsecase _loadFollowingPreferencesUseCase;

  Map<String, String> _tourImageUrls = {};
  final Set<String> _loadingTourImageIds = {};
  List<RankingsEntity> _allPlayers = [];
  List<TournamentEntity> _allTours = [];
  Map<String, String> _tourImagePaths = {};
  String _searchPlayerQuery = '';
  String _searchTourQuery = '';
  String? _userId;
  Set<int> _followedTourIds = {};
  Set<int> _followedPlayerIds = {};
  bool _preferencesLoaded = false;
  int _sessionGeneration = 0;

  List<RankingsEntity> _filterPlayers() {
    return _searchPlayerQuery.isEmpty
        ? _allPlayers
        : _allPlayers.where((player) {
            final playerName = player.playerName.toLowerCase();
            return playerName.contains(_searchPlayerQuery);
          }).toList();
  }

  List<TournamentEntity> _filterTours() {
    return _searchTourQuery.isEmpty
        ? _allTours
        : _allTours.where((tour) {
            final tourName = tour.tournamentName.toLowerCase();
            final eventType = tour.eventType.toLowerCase();
            final surface = tour.tournamentSurface.toLowerCase();

            return tourName.contains(_searchTourQuery) ||
                eventType.contains(_searchTourQuery) ||
                surface.contains(_searchTourQuery);
          }).toList();
  }

  void _filterPlayersAndEmit(Emitter<FollowingState> emit) {
    if (state.selectedFollowingType != FollowingType.players) return;

    emit(
      FetchedPlayers(
        players: _filterPlayers(),
        followedPlayerIds: Set<int>.unmodifiable(_followedPlayerIds),
        followedTourIds: Set<int>.unmodifiable(_followedTourIds),
        preferencesLoaded: _preferencesLoaded,
        selectedFollowingType: FollowingType.players,
      ),
    );
  }

  void _filterToursAndEmit(Emitter<FollowingState> emit) {
    if (state.selectedFollowingType != FollowingType.tours) return;

    emit(
      FetchedTours(
        tours: _filterTours(),
        tourImagePaths: Map<String, String>.unmodifiable(_tourImagePaths),
        tourImageUrls: Map<String, String>.unmodifiable(_tourImageUrls),
        followedPlayerIds: Set<int>.unmodifiable(_followedPlayerIds),
        followedTourIds: Set<int>.unmodifiable(_followedTourIds),
        preferencesLoaded: _preferencesLoaded,
        selectedFollowingType: FollowingType.tours,
      ),
    );
  }

  void _emitPreferencesSnapshot(Emitter<FollowingState> emit) {
    final followedPlayerIds = Set<int>.unmodifiable(_followedPlayerIds);
    final followedTourIds = Set<int>.unmodifiable(_followedTourIds);
    final selectedType = state.selectedFollowingType;

    if (state is Loading) {
      emit(
        Loading(
          selectedFollowingType: selectedType,
          followedPlayerIds: followedPlayerIds,
          followedTourIds: followedTourIds,
          preferencesLoaded: _preferencesLoaded,
        ),
      );
      return;
    }

    if (state is FetchingError) {
      final currentState = state as FetchingError;

      emit(
        FetchingError(
          failure: currentState.failure,
          selectedFollowingType: selectedType,
          followedPlayerIds: followedPlayerIds,
          followedTourIds: followedTourIds,
          preferencesLoaded: _preferencesLoaded,
        ),
      );
      return;
    }

    if (selectedType == FollowingType.players && (state is FetchedPlayers || _allPlayers.isNotEmpty)) {
      _filterPlayersAndEmit(emit);
      return;
    }

    if (selectedType == FollowingType.tours && (state is FetchedTours || _allTours.isNotEmpty)) {
      _filterToursAndEmit(emit);
      return;
    }

    emit(
      FollowingInitial(
        selectedFollowingType: selectedType,
        followedPlayerIds: followedPlayerIds,
        followedTourIds: followedTourIds,
        preferencesLoaded: _preferencesLoaded,
      ),
    );
  }

  Future<void> _onChangeFollowingType(ChangeFollowingType event, Emitter<FollowingState> emit) async {
    if (event.type == state.selectedFollowingType) return;

    if (event.type == FollowingType.players) {
      if (_allPlayers.isNotEmpty) {
        emit(
          FetchedPlayers(
            players: _filterPlayers(),
            followedPlayerIds: Set<int>.unmodifiable(_followedPlayerIds),
            followedTourIds: Set<int>.unmodifiable(_followedTourIds),
            preferencesLoaded: _preferencesLoaded,
            selectedFollowingType: FollowingType.players,
          ),
        );
        return;
      }

      emit(
        Loading(
          selectedFollowingType: FollowingType.players,
          followedPlayerIds: Set<int>.unmodifiable(_followedPlayerIds),
          followedTourIds: Set<int>.unmodifiable(_followedTourIds),
          preferencesLoaded: _preferencesLoaded,
        ),
      );
      add(const GetAllPlayers());
    } else {
      if (_allTours.isNotEmpty) {
        emit(
          FetchedTours(
            tours: _filterTours(),
            tourImagePaths: Map<String, String>.unmodifiable(_tourImagePaths),
            tourImageUrls: Map<String, String>.unmodifiable(_tourImageUrls),
            followedPlayerIds: Set<int>.unmodifiable(_followedPlayerIds),
            followedTourIds: Set<int>.unmodifiable(_followedTourIds),
            preferencesLoaded: _preferencesLoaded,
            selectedFollowingType: FollowingType.tours,
          ),
        );
        return;
      }

      emit(
        Loading(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: Set<int>.unmodifiable(_followedPlayerIds),
          followedTourIds: Set<int>.unmodifiable(_followedTourIds),
          preferencesLoaded: _preferencesLoaded,
        ),
      );
      add(const GetAllTours());
    }
  }

  Future<void> _onGetAllPlayers(GetAllPlayers event, Emitter<FollowingState> emit) async {
    final generation = _sessionGeneration;
    if (state is! FetchedPlayers) {
      emit(
        Loading(
          selectedFollowingType: FollowingType.players,
          followedPlayerIds: Set<int>.unmodifiable(_followedPlayerIds),
          followedTourIds: Set<int>.unmodifiable(_followedTourIds),
          preferencesLoaded: _preferencesLoaded,
        ),
      );
    }

    final result = await _getFollowingPlayersUseCase();
    if (generation != _sessionGeneration) return;

    switch (result) {
      case Success(:final data):
        _allPlayers = data;
        if (state.selectedFollowingType == FollowingType.players) {
          _filterPlayersAndEmit(emit);
        }

      case FailureResult(:final failure):
        if (state.selectedFollowingType == FollowingType.players) {
          emit(
            FetchingError(
              failure: failure,
              followedPlayerIds: Set<int>.unmodifiable(_followedPlayerIds),
              followedTourIds: Set<int>.unmodifiable(_followedTourIds),
              preferencesLoaded: _preferencesLoaded,
              selectedFollowingType: FollowingType.players,
            ),
          );
        }
    }
  }

  Future<void> _onGetAllTours(GetAllTours event, Emitter<FollowingState> emit) async {
    final generation = _sessionGeneration;
    if (state is! FetchedTours) {
      emit(
        Loading(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: Set<int>.unmodifiable(_followedPlayerIds),
          followedTourIds: Set<int>.unmodifiable(_followedTourIds),
          preferencesLoaded: _preferencesLoaded,
        ),
      );
    }

    final result = await _fetchAllToursUsecase();
    if (generation != _sessionGeneration) return;

    switch (result) {
      case Success(:final data):
        _allTours = data;

        final imageResult = await _getTourImagePathsUseCase();
        if (generation != _sessionGeneration) return;

        switch (imageResult) {
          case Success(:final data):
            _tourImagePaths = data;
            if (state.selectedFollowingType == FollowingType.tours) {
              _filterToursAndEmit(emit);
            }

          case FailureResult(:final failure):
            if (state.selectedFollowingType == FollowingType.tours) {
              emit(
                FetchingError(
                  failure: failure,
                  followedPlayerIds: Set<int>.unmodifiable(_followedPlayerIds),
                  followedTourIds: Set<int>.unmodifiable(_followedTourIds),
                  preferencesLoaded: _preferencesLoaded,
                  selectedFollowingType: FollowingType.tours,
                ),
              );
            }
        }

      case FailureResult(:final failure):
        if (state.selectedFollowingType == FollowingType.tours) {
          emit(
            FetchingError(
              failure: failure,
              followedPlayerIds: Set<int>.unmodifiable(_followedPlayerIds),
              followedTourIds: Set<int>.unmodifiable(_followedTourIds),
              preferencesLoaded: _preferencesLoaded,
              selectedFollowingType: FollowingType.tours,
            ),
          );
        }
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
    final generation = _sessionGeneration;
    final tourId = event.tourId;

    if (_tourImageUrls.containsKey(tourId)) return;

    if (!_loadingTourImageIds.add(tourId)) return;

    try {
      final imagePath = _tourImagePaths[tourId];

      if (imagePath == null || imagePath.isEmpty) return;

      final result = await _getTourImageUrlUseCase(imagePath);
      if (generation != _sessionGeneration) return;

      switch (result) {
        case Success(:final data):
          _tourImageUrls = {..._tourImageUrls, tourId: data};

          if (state.selectedFollowingType == FollowingType.tours && state is FetchedTours) {
            _filterToursAndEmit(emit);
          }

        case FailureResult():
          return;
      }
    } finally {
      _loadingTourImageIds.remove(tourId);
    }
  }

  Future<void> _onLoadFollowingPreferences(LoadFollowingPreferences event, Emitter<FollowingState> emit) async {
    final isUserSwitch = _userId != null && _userId != event.userId;
    if (_userId != event.userId) {
      if (isUserSwitch) {
        _sessionGeneration++;
      }
      _userId = event.userId;
      _followedTourIds = {};
      _followedPlayerIds = {};
      _preferencesLoaded = false;
      _emitPreferencesSnapshot(emit);
    }

    final generation = _sessionGeneration;

    final result = await _loadFollowingPreferencesUseCase(userId: event.userId);

    if (generation != _sessionGeneration || _userId != event.userId) return;

    switch (result) {
      case Success(:final data):
        _followedTourIds = Set<int>.of(data.tourIds);
        _followedPlayerIds = Set<int>.of(data.playerIds);
        _preferencesLoaded = true;

        if (state.selectedFollowingType == FollowingType.players) {
          if (state is FetchedPlayers || _allPlayers.isNotEmpty) {
            _filterPlayersAndEmit(emit);
          } else {
            _emitPreferencesSnapshot(emit);
          }
        } else {
          if (state is FetchedTours || _allTours.isNotEmpty) {
            _filterToursAndEmit(emit);
          } else {
            _emitPreferencesSnapshot(emit);
          }
        }

      case FailureResult():
        _preferencesLoaded = false;
        _emitPreferencesSnapshot(emit);
    }
  }

  void _onClearFollowingPreferences(ClearFollowingPreferences event, Emitter<FollowingState> emit) {
    _sessionGeneration++;
    _userId = null;
    _followedTourIds = {};
    _followedPlayerIds = {};
    _preferencesLoaded = false;
    _loadingTourImageIds.clear();
    _searchPlayerQuery = '';
    _searchTourQuery = '';

    emit(
      FollowingInitial(
        selectedFollowingType: state.selectedFollowingType,
        followedPlayerIds: const {},
        followedTourIds: const {},
        preferencesLoaded: false,
      ),
    );
  }

  Future<void> _onFollowTour(FollowTourRequested event, Emitter<FollowingState> emit) async {
    final userId = _userId;
    final generation = _sessionGeneration;

    if (userId == null || !_preferencesLoaded) return;

    final result = await _followTourUsecase(userId: userId, tourId: event.tourId);
    if (generation != _sessionGeneration || _userId != userId) return;

    switch (result) {
      case Success():
        _followedTourIds = {..._followedTourIds, event.tourId};
        _emitCurrentCatalogue(emit);

      case FailureResult():
    }
  }

  Future<void> _onUnfollowTour(UnfollowTourRequested event, Emitter<FollowingState> emit) async {
    final userId = _userId;
    final generation = _sessionGeneration;

    if (userId == null || !_preferencesLoaded) return;

    final result = await _unfollowTourUsecase(userId: userId, tourId: event.tourId);
    if (generation != _sessionGeneration || _userId != userId) return;

    switch (result) {
      case Success():
        _followedTourIds = {..._followedTourIds}..remove(event.tourId);
        _emitCurrentCatalogue(emit);

      case FailureResult():
    }
  }

  Future<void> _onFollowPlayer(FollowPlayerRequested event, Emitter<FollowingState> emit) async {
    final userId = _userId;
    final generation = _sessionGeneration;

    if (userId == null || !_preferencesLoaded) return;

    final result = await _followPlayerUsecase(userId: userId, playerId: event.playerId);
    if (generation != _sessionGeneration || _userId != userId) return;

    switch (result) {
      case Success():
        _followedPlayerIds = {..._followedPlayerIds, event.playerId};
        _emitCurrentCatalogue(emit);

      case FailureResult():
    }
  }

  Future<void> _onUnfollowPlayer(UnfollowPlayerRequested event, Emitter<FollowingState> emit) async {
    final userId = _userId;
    final generation = _sessionGeneration;

    if (userId == null || !_preferencesLoaded) return;

    final result = await _unfollowPlayerUsecase(userId: userId, playerId: event.playerId);
    if (generation != _sessionGeneration || _userId != userId) return;

    switch (result) {
      case Success():
        _followedPlayerIds = {..._followedPlayerIds}..remove(event.playerId);
        _emitCurrentCatalogue(emit);

      case FailureResult():
    }
  }

  void _emitCurrentCatalogue(Emitter<FollowingState> emit) {
    if (state.selectedFollowingType == FollowingType.players) {
      _filterPlayersAndEmit(emit);
    } else {
      _filterToursAndEmit(emit);
    }
  }
}
