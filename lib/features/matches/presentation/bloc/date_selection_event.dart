part of 'date_selection_bloc.dart';

sealed class DateSelectionEvent extends Equatable {
  const DateSelectionEvent();

  @override
  List<Object> get props => [];
}

final class DateSelected extends DateSelectionEvent {
  const DateSelected(this.date);
  final DateTime date;

  @override
  List<Object> get props => [date];
}

final class CustomDatePicked extends DateSelectionEvent {
  const CustomDatePicked(this.date);
  final DateTime date;

  @override
  List<Object> get props => [date];
}

final class TodayPressed extends DateSelectionEvent {
  const TodayPressed();
}
