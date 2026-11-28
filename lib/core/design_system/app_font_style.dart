import 'package:drop_volley/core/design_system/app_font_size.dart';
import 'package:material_ui/material_ui.dart';

final class AppFontStyle {
  AppFontStyle._();

  static const String fontfamily = 'Inter';

  static const TextStyle _base = TextStyle(fontFamily: fontfamily, letterSpacing: 0);

  static TextStyle get barndLogo => _base.copyWith(
    fontSize: AppFontSize.heading1,
    fontWeight: FontWeight.w900,
    height: 1.083,
    letterSpacing: AppFontSize.heading1 * -0.04,
  );

  static TextStyle get displayLarge => _base.copyWith(
    fontSize: AppFontSize.display,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: AppFontSize.display * -0.02,
  );

  static TextStyle get displayMedium => _base.copyWith(
    fontSize: AppFontSize.heading3,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: AppFontSize.heading3 * -0.02,
  );

  static TextStyle get displaySmall => _base.copyWith(
    fontSize: AppFontSize.heading1,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: AppFontSize.heading1 * -0.01,
  );

  static TextStyle get heading1 =>
      _base.copyWith(fontSize: AppFontSize.heading1, fontWeight: FontWeight.w700, height: 1.25);

  static TextStyle get heading2 => _base.copyWith(fontSize: AppFontSize.xxl, fontWeight: FontWeight.w700, height: 1.30);

  static TextStyle get heading3 => _base.copyWith(fontSize: AppFontSize.xl, fontWeight: FontWeight.w600, height: 1.333);

  static TextStyle get heading4 => _base.copyWith(fontSize: AppFontSize.lg, fontWeight: FontWeight.w700, height: 1.25);

  static TextStyle get heading5 => _base.copyWith(fontSize: AppFontSize.md, fontWeight: FontWeight.w600, height: 1.25);

  static TextStyle get heading6 => _base.copyWith(fontSize: AppFontSize.md, fontWeight: FontWeight.w600, height: 1.286);

  static TextStyle get bodyLargeBold =>
      _base.copyWith(fontSize: AppFontSize.lg, fontWeight: FontWeight.w600, height: 1.375);

  static TextStyle get bodyLarge =>
      _base.copyWith(fontSize: AppFontSize.lg, fontWeight: FontWeight.w400, height: 1.375);

  static TextStyle get bodyBold => _base.copyWith(fontSize: AppFontSize.md, fontWeight: FontWeight.w600, height: 1.286);

  static TextStyle get bodyMedium =>
      _base.copyWith(fontSize: AppFontSize.md, fontWeight: FontWeight.w400, height: 1.35);

  static TextStyle get bodyRegular =>
      _base.copyWith(fontSize: AppFontSize.sm, fontWeight: FontWeight.w400, height: 1.308);

  static TextStyle get bodySmall =>
      _base.copyWith(fontSize: AppFontSize.sm, fontWeight: FontWeight.w400, height: 1.333);

  static TextStyle get labelLarge =>
      _base.copyWith(fontSize: AppFontSize.md, fontWeight: FontWeight.w600, height: 1.286);

  static TextStyle get labelMedium =>
      _base.copyWith(fontSize: AppFontSize.sm, fontWeight: FontWeight.w500, height: 1.308);

  static TextStyle get labelSmall =>
      _base.copyWith(fontSize: AppFontSize.sm, fontWeight: FontWeight.w500, height: 1.333);

  static TextStyle get navigationLabel =>
      _base.copyWith(fontSize: AppFontSize.xs, fontWeight: FontWeight.w500, height: 1.20);

  static TextStyle get captionLarge =>
      _base.copyWith(fontSize: AppFontSize.sm, fontWeight: FontWeight.w400, height: 1.333);

  static TextStyle get captionMedium =>
      _base.copyWith(fontSize: AppFontSize.xs, fontWeight: FontWeight.w400, height: 1.273);

  static TextStyle get captionSmall =>
      _base.copyWith(fontSize: AppFontSize.xs, fontWeight: FontWeight.w400, height: 1.20);

  static TextStyle get captionCaps => _base.copyWith(
    fontSize: AppFontSize.xs,
    fontWeight: FontWeight.w700,
    height: 1.0,
    letterSpacing: AppFontSize.xs * 0.05,
  );

  static TextStyle get scoreNumeric =>
      _base.copyWith(fontSize: AppFontSize.md, fontWeight: FontWeight.w600, height: 1.286);

  static TextStyle get statNumericLarge =>
      _base.copyWith(fontSize: AppFontSize.xxl, fontWeight: FontWeight.w700, height: 1.20);

  static TextStyle get statNumeric =>
      _base.copyWith(fontSize: AppFontSize.md, fontWeight: FontWeight.w600, height: 1.286);

  static TextStyle get timerNumeric =>
      _base.copyWith(fontSize: AppFontSize.sm, fontWeight: FontWeight.w600, height: 1.20);
}
