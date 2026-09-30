import 'dart:async';

import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/usecases/connect_live_matches_usecase.dart';
import 'package:drop_volley/features/matches/domain/usecases/disconnect_live_matches_usecase.dart';
import 'package:drop_volley/features/matches/domain/usecases/fetch_fixtures_usecase.dart';
import 'package:drop_volley/features/matches/domain/usecases/seed_live_fixtures_usecase.dart';
import 'package:drop_volley/features/matches/domain/usecases/watch_live_fixtures_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'fixtures_event.dart';
part 'fixtures_state.dart';

class FixturesBloc extends Bloc<FixturesEvent, FixturesState> {
  FixturesBloc({
    required this._fetchFixturesUsecase,
    required this._connectLiveMatchesUsecase,
    required this._watchLiveFixturesUsecase,
    required this._disconnectLiveMatchesUsecase,
    required this._seedLiveFixturesUsecase,
  }) : super(FixturesInitial()) {
    on<FetchFixtures>(_onFetchFixtures);
    on<_LiveFixturesUpdated>(_onLiveFixturesUpdated);
    on<ResumeLiveUpdates>(_onResumeLiveUpdates);
    on<PauseLiveUpdates>(_onPauseLiveUpdates);
  }

  final FetchFixturesUsecase _fetchFixturesUsecase;
  final ConnectLiveMatchesUsecase _connectLiveMatchesUsecase;
  final WatchLiveFixturesUsecase _watchLiveFixturesUsecase;
  final DisconnectLiveMatchesUsecase _disconnectLiveMatchesUsecase;
  final SeedLiveFixturesUsecase _seedLiveFixturesUsecase;
  StreamSubscription<List<MatchByTournamentEntity>>? _liveSubscription;
  bool _isConnected = false;

  Future<void> _onFetchFixtures(FetchFixtures event, Emitter<FixturesState> emit) async {
    emit(FixturesLoading());

    final result = await _fetchFixturesUsecase(event.dateTime);

    switch (result) {
      case Success(:final data):
        _seedLiveFixturesUsecase(data);

        emit(FixturesFetched(matches: data));

        final hasLiveMatch = data.any((tournament) => tournament.matches.any((match) => match.isLive));

        if (hasLiveMatch && !_isConnected) {
          await _connectLiveMatchesUsecase();
          await _listenToLiveFixtures();
          _isConnected = true;
        }

        if (!hasLiveMatch && _isConnected) {
          await _disconnectLiveMatchesUsecase();
          await _liveSubscription?.cancel();
          _liveSubscription = null;
          _isConnected = false;
        }
      case FailureResult(:final failure):
        emit(FixturesFetchedError(failure: failure));
    }
  }

  Future<void> _listenToLiveFixtures() async {
    await _liveSubscription?.cancel();

    _liveSubscription = _watchLiveFixturesUsecase().listen((List<MatchByTournamentEntity> matches) {
      add(_LiveFixturesUpdated(matches));
    });
  }

  Future<void> _onLiveFixturesUpdated(_LiveFixturesUpdated event, Emitter<FixturesState> emit) async {
    emit(FixturesFetched(matches: event.matches));
  }

  Future<void> _onPauseLiveUpdates(PauseLiveUpdates event, Emitter<FixturesState> emit) async {
    if (!_isConnected) return;

    await _disconnectLiveMatchesUsecase();
    await _liveSubscription?.cancel();

    _liveSubscription = null;
    _isConnected = false;
  }

  Future<void> _onResumeLiveUpdates(ResumeLiveUpdates event, Emitter<FixturesState> emit) async {
    if (_isConnected) return;

    final current = state;

    if (current is! FixturesFetched) return;

    final hasLive = current.matches.any((t) => t.matches.any((m) => m.isLive));

    if (!hasLive) return;

    _seedLiveFixturesUsecase(current.matches);

    await _connectLiveMatchesUsecase();

    await _listenToLiveFixtures();

    _isConnected = true;
  }

  @override
  Future<void> close() async {
    await _liveSubscription?.cancel();

    if (_isConnected) {
      await _disconnectLiveMatchesUsecase();
    }

    return super.close();
  }
}
