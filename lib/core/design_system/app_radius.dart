import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Centralized raidus tokens scaled responsively via [ScreenUtil].
final class AppRadius {
  AppRadius._();

  static double get xs => 4.r;

  static double get sm => 8.r;

  static double get md => 12.r;

  static double get lg => 16.r;

  static double get xl => 20.r;

  static double get xxl => 24.r;

  static double get xxxl => 32.r;

  static double get full => 999.r;
}
