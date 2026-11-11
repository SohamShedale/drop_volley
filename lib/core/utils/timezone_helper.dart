import 'package:flutter_timezone/flutter_timezone.dart';

class TimezoneHelper {
  TimezoneHelper._();

  static Future<String> getDeviceTimezone() async {
    final timezoneInfo = await FlutterTimezone.getLocalTimezone();
    return timezoneInfo.identifier;
  }
}
