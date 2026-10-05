import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';
import 'package:drop_volley/features/rankings/domain/usecases/fetch_rankings_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'rankings_event.dart';
part 'rankings_state.dart';

class RankingsBloc extends Bloc<RankingsEvent, RankingsState> {
  RankingsBloc({required this._fetchRankingsUsecase}) : super(RankingsInitial()) {
    on<FetchRankings>(_onFetchRankings);
    on<SearchPlayer>(_onSearchPlayer);
  }

  final FetchRankingsUsecase _fetchRankingsUsecase;

  List<RankingsEntity> _allRankings = [];
  EventType? _selectedEventType;
  String _currentQuery = '';

  Future<void> _onFetchRankings(FetchRankings event, Emitter<RankingsState> emit) async {
    _selectedEventType = event.eventType;

    emit(RankingsLoading(selectedEventType: event.eventType));

    final result = await _fetchRankingsUsecase(event.eventType);

    switch (result) {
      case Success(:final data):
        final sortedRankings = List<RankingsEntity>.from(data)..sort((a, b) => a.playerRank.compareTo(b.playerRank));
        _allRankings = sortedRankings;
        _filterAndEmit(emit);
      case FailureResult(:final failure):
        emit(RankingsFetchError(failure: failure, selectedEventType: event.eventType));
    }
  }

  Future<void> _onSearchPlayer(SearchPlayer event, Emitter<RankingsState> emit) async {
    _currentQuery = event.query.trim().toLowerCase();
    _filterAndEmit(emit);
  }

  void _filterAndEmit(Emitter<RankingsState> emit) {
    if (_selectedEventType == null) return;

    final filtered = (_currentQuery.isEmpty)
        ? _allRankings
        : _allRankings.where((rank) {
            final playerName = rank.playerName.toLowerCase();
            return playerName.contains(_currentQuery);
          }).toList();

    emit(
      RankingsFetched(
        rankings: filtered,
        selectedEventType: _selectedEventType!,
        searchQuery: _currentQuery.isEmpty ? null : _currentQuery,
      ),
    );
  }
}
