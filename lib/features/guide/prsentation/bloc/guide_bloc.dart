import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/guide/domain/entities/guide_entity.dart';
import 'package:drop_volley/features/guide/domain/usecases/fetch_tennis_guide_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'guide_event.dart';
part 'guide_state.dart';

class GuideBloc extends Bloc<GuideEvent, GuideState> {
  GuideBloc({required this._fetchTennisGuideUsecase}) : super(GuideInitial()) {
    on<FetchTennisGuide>(_onFetchTennisGuide);
  }

  final FetchTennisGuideUsecase _fetchTennisGuideUsecase;

  Future<void> _onFetchTennisGuide(FetchTennisGuide event, Emitter<GuideState> emit) async {
    emit(const LoadingGuide());

    final result = await _fetchTennisGuideUsecase();

    switch (result) {
      case Success(:final data):
        emit(FetchedGuide(guide: data));
      case FailureResult(:final failure):
        emit(FetchedGuideFailure(failure: failure));
    }
  }
}
