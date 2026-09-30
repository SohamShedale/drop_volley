part of 'date_selection_bloc.dart';

final class DateSelectionState extends Equatable {
  const DateSelectionState({required this.selectedDate, required this.anchorDate});

  final DateTime selectedDate;
  final DateTime anchorDate;

  List<DateTime> get windowDates => List.generate(15, (i) => anchorDate.add(Duration(days: i - 7)));

  DateSelectionState copyWith({DateTime? selectedDate, DateTime? anchorDate}) {
    return DateSelectionState(
      selectedDate: selectedDate ?? this.selectedDate,
      anchorDate: anchorDate ?? this.anchorDate,
    );
  }

  @override
  List<Object> get props => [selectedDate, anchorDate];
}
