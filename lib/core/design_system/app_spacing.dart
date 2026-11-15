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

  static double get s18 => 18.w;

  static double get s20 => 20.w;

  static double get s22 => 22.w;

  static double get lg => 24.w;

  static double get s26 => 26.w;

  static double get s28 => 28.w;

  static double get xl => 32.w;

  static double get s36 => 36.w;

  static double get s38 => 38.w;

  static double get s40 => 40.w;

  static double get s44 => 44.w;

  static double get xxl => 48.w;

  static double get s52 => 52.w;

  static double get s56 => 56.w;

  static double get xxxl => 64.w;

  static double get s70 => 70.w;

  static double get s72 => 72.w;

  static double get s76 => 76.w;

  static double get s80 => 80.w;

  static double get s84 => 84.w;

  static double get s90 => 90.w;

  static double get s110 => 110.w;

  static double get s120 => 120.w;

  static double get s150 => 150.w;

  static double get s200 => 200.w;

  static double get s280 => 280.w;

  static double get s400 => 400.w;

  static double get s420 => 420.w;

  static double get s600 => 600.w;
}

extension SpacingUnscaled on double {
  /// Unscales a [ScreenUtil] `.w` value so that on tablets it evaluates
  /// to its base design token (dp) instead of being multiplied by ScreenUtil's width factor.
  double get unscaled {
    final scale = ScreenUtil().scaleWidth;
    return scale > 0 ? this / scale : this;
  }
}
