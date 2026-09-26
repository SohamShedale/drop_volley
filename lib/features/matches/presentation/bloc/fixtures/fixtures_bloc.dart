import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/usecases/fetch_fixtures_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'fixtures_event.dart';
part 'fixtures_state.dart';

class FixturesBloc extends Bloc<FixturesEvent, FixturesState> {
  FixturesBloc(this._fetchFixturesUsecase) : super(FixturesInitial()) {
    on<FetchFixtures>(_onFetchFixtures);
  }

  final FetchFixturesUsecase _fetchFixturesUsecase;

  Future<void> _onFetchFixtures(FetchFixtures event, Emitter<FixturesState> emit) async {
    emit(FixturesLoading());

    final result = await _fetchFixturesUsecase(event.dateTime);

    switch (result) {
      case Success(:final data):
        emit(FixturesFetched(matches: data));
      case FailureResult(:final failure):
        emit(FixturesFetchedError(failure: failure));
    }
  }
}
