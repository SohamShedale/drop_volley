import 'package:drop_volley/features/matches/domain/usecases/fetch_fixtures_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'fixtures_event.dart';
part 'fixtures_state.dart';

class FixturesBloc extends Bloc<FixturesEvent, FixturesState> {
  FixturesBloc(this._fetchFixturesUsecase) : super(FixturesInitial()) {
    on<FixturesEvent>((event, emit) {});
  }

  final FetchFixturesUsecase _fetchFixturesUsecase;
}
