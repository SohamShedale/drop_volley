import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Centralized font sizes used for [Text] across the application.
final class AppFontSize {
  AppFontSize._();

  static double get xs => 10.sp;
  static double get sm => 12.sp;
  static double get md => 14.sp;
  static double get lg => 16.sp;
  static double get xl => 18.sp;
  static double get xxl => 20.sp;

  static double get xxxl => 22.sp;
  static double get heading1 => 24.sp;
  static double get heading2 => 26.sp;
  static double get heading3 => 28.sp;
  static double get display => 32.sp;

  static double get displayLg => 36.sp;
  static double get displayXl => 40.sp;
  static double get display2Xl => 48.sp;
}
