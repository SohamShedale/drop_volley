import 'package:drop_volley/app/theme/app_colors.dart';
import 'package:drop_volley/app/theme/app_text_theme.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:flutter/material.dart';

/// Single source of truth for application [ThemeData] configurations.
///
/// Bundles design system tokens-including [AppColors] extensions,
/// [AppTextTheme] typography, and core widget component themes-into
/// ready-to-use light and dark [ThemeData] instances
/// ```dart
/// MaterialApp(
///   theme: AppTheme.light(),
///   darkTheme: AppTheme.dark(),
///   home: const HomeScreen(),
/// );
/// ```
final class AppTheme {
  AppTheme._();

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Inter',
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.light.background,
      textTheme: AppTextTheme.light,
      extensions: const [AppColors.light],
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.light.primary,
        circularTrackColor: Colors.transparent,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.light.background,
        titleSpacing: 0,
        scrolledUnderElevation: 0,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.dragged)) {
            return AppColors.light.primary;
          }
          return AppColors.light.contentMuted.withValues(alpha: 0.5);
        }),
        thickness: WidgetStateProperty.all(AppSpacing.s6),
        radius: Radius.circular(AppRadius.sm),
        crossAxisMargin: AppSpacing.xxs,
        mainAxisMargin: AppSpacing.sm,
      ),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Inter',
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.dark.background,
      textTheme: AppTextTheme.dark,
      extensions: const [AppColors.dark],
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.dark.primary,
        circularTrackColor: Colors.transparent,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.dark.background,
        titleSpacing: 0,
        scrolledUnderElevation: 0,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.dragged)) {
            return AppColors.dark.primary;
          }
          return AppColors.dark.contentMuted.withValues(alpha: 0.5);
        }),
        thickness: WidgetStateProperty.all(AppSpacing.s6),
        radius: Radius.circular(AppRadius.sm),
        crossAxisMargin: AppSpacing.xxs,
        mainAxisMargin: AppSpacing.sm,
      ),
    );
  }
}
