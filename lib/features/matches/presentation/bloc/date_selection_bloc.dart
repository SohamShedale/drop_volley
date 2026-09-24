import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'date_selection_event.dart';
part 'date_selection_state.dart';

class DateSelectionBloc extends Bloc<DateSelectionEvent, DateSelectionState> {
  DateSelectionBloc()
    : super(DateSelectionState(selectedDate: DateTime.now().dateOnly, anchorDate: DateTime.now().dateOnly)) {
    on<DateSelected>((event, emit) {
      emit(state.copyWith(selectedDate: event.date.dateOnly));
    });

    on<CustomDatePicked>((event, emit) {
      final picked = event.date.dateOnly;
      emit(state.copyWith(selectedDate: picked, anchorDate: picked));
    });

    on<TodayPressed>((event, emit) {
      final today = DateTime.now().dateOnly;
      emit(state.copyWith(selectedDate: today, anchorDate: today));
    });
  }
}
