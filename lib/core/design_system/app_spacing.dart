import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Centralized layout spacing tokens scaled responsively via [ScreenUtil].
///
/// Follows a strict 4pt/8pt grid system for margins, paddings, gaps, and offsets.
///
/// Example:
/// ```dart
/// SizedBox(height: AppSpacing.md);
/// Padding(padding: EdgeInsets.all(AppSpacing.lg));
/// ```
final class AppSpacing {
  AppSpacing._();

  static double get xxs => 2.w;

  static double get xs => 4.w;

  static double get s6 => 6.w;

  static double get sm => 8.w;

  static double get s10 => 10.w;

  static double get s12 => 12.w;

  static double get s14 => 14.w;

  static double get md => 16.w;

  static double get s20 => 20.w;

  static double get lg => 24.w;

  static double get s28 => 28.w;

  static double get xl => 32.w;

  static double get s36 => 36.w;

  static double get s40 => 40.w;

  static double get xxl => 48.w;

  static double get s56 => 56.w;

  static double get xxxl => 64.w;

  static double get s72 => 72.w;

  static double get s80 => 80.w;
}
