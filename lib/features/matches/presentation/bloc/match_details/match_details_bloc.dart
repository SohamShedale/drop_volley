import 'dart:async';

import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/domain/usecases/watch_match_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'match_details_event.dart';
part 'match_details_state.dart';

class MatchDetailsBloc extends Bloc<MatchDetailsEvent, MatchDetailsState> {
  MatchDetailsBloc(this._watchMatchUsecase) : super(MatchDetailsInitial()) {
    on<InitializeMatchDetails>(_onInitializeMatchDetails);
    on<_LiveMatchUpdated>(_onLiveMatchUpdated);
  }
  final WatchMatchUsecase _watchMatchUsecase;

  StreamSubscription<MatchEntity>? _subscription;

  Future<void> _onInitializeMatchDetails(InitializeMatchDetails event, Emitter<MatchDetailsState> emit) async {
    emit(MatchDetailsLoaded(event.match));

    if (!event.match.isLive) {
      return;
    }

    await _subscription?.cancel();

    _subscription = _watchMatchUsecase(event.match.matchId).listen((match) {
      add(_LiveMatchUpdated(match));
    });
  }

  void _onLiveMatchUpdated(_LiveMatchUpdated event, Emitter<MatchDetailsState> emit) {
    emit(MatchDetailsLoaded(event.match));
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
