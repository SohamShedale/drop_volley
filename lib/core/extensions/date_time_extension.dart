// Utility to normalize DateTime to midnight (YYYY-MM-DD 00:00:00.000)
import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  DateTime get dateOnly => DateTime(year, month, day);

  String get yyyyMmDd => DateFormat('yyyy-MM-dd').format(this);
}
