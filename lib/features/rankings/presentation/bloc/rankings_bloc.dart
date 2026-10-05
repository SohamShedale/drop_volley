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
  }

  final FetchRankingsUsecase _fetchRankingsUsecase;

  Future<void> _onFetchRankings(FetchRankings event, Emitter<RankingsState> emit) async {
    emit(RankingsLoading(selectedEventType: event.eventType));

    final result = await _fetchRankingsUsecase(event.eventType);

    switch (result) {
      case Success(:final data):
        final sortedRankings = List<RankingsEntity>.from(data)..sort((a, b) => a.playerRank.compareTo(b.playerRank));
        emit(RankingsFetched(rankings: sortedRankings, selectedEventType: event.eventType));
      case FailureResult(:final failure):
        emit(RankingsFetchError(failure: failure, selectedEventType: event.eventType));
    }
  }
}
