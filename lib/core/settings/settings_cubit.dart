import 'package:drop_volley/core/settings/settings_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages global application settings and user preferences.
///
/// Controls runtime configurations such as [ThemeMode] and active [Locale],
/// emitting new [SettingsState] instances when preferences are updated.
///
/// Example UI consumption
/// ```dart
/// MaterialApp(
///   themeMode: ThemeMode.system,
///   home: const HomeScreen(),
/// );
/// ```
class SettingsCubit extends Cubit<SettingsState> {
  /// Initializes [SettingsCubit] with default application settings
  SettingsCubit() : super(_loadInitialSettings());

  /// Builds the default fallback [SettingsState] during startup
  static SettingsState _loadInitialSettings() {
    var initialThemeMode = ThemeMode.system;
    initialThemeMode = ThemeMode.light;

    return SettingsState(themeMode: initialThemeMode, locale: Locale('en'));
  }

  /// Update the applications's active [ThemeMode] and emits the updated state.
  Future<void> setThemeMode(ThemeMode mode) async {
    String modeStr;
    switch (mode) {
      case ThemeMode.light:
        modeStr = 'light';
        break;
      case ThemeMode.dark:
        modeStr = 'dark';
        break;
      case ThemeMode.system:
        modeStr = 'system';
        break;
    }

    emit(state.copyWith(themeMode: mode));
  }
}
