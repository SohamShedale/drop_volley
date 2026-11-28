import 'package:drop_volley/app/theme/app_colors.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:material_ui/material_ui.dart';

extension ThemeExtension on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}

extension ThemeModeExtension on ThemeMode {
  String localizedName(BuildContext context) {
    final locale = context.locale;
    return switch (this) {
      ThemeMode.light => locale.light,
      ThemeMode.dark => locale.dark,
      ThemeMode.system => locale.system,
    };
  }
}

extension AppThemesX on AppThemes {
  ThemeMode toThemeMode() {
    return switch (this) {
      AppThemes.light => ThemeMode.light,
      AppThemes.dark => ThemeMode.dark,
      AppThemes.system => ThemeMode.system,
    };
  }

  static AppThemes fromThemeMode(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.light => AppThemes.light,
      ThemeMode.dark => AppThemes.dark,
      ThemeMode.system => AppThemes.system,
    };
  }
}
