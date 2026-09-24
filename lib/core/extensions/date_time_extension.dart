// Utility to normalize DateTime to midnight (YYYY-MM-DD 00:00:00.000)
extension DateTimeExtension on DateTime {
  DateTime get dateOnly => DateTime(year, month, day);
}
