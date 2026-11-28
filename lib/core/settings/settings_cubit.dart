import 'package:drop_volley/core/settings/settings_state.dart';
import 'package:drop_volley/core/storage/app_storage.dart';
import 'package:drop_volley/core/storage/storage_keys.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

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
  SettingsCubit({required AppStorage storage}) : _storage = storage, super(_loadInitialSettings(storage));

  final AppStorage _storage;

  /// Builds the default fallback [SettingsState] during startup
  static SettingsState _loadInitialSettings(AppStorage storage) {
    final themeStr = storage.readString(StorageKeys.themeMode);
    var initialThemeMode = ThemeMode.system;
    if (themeStr == 'light') {
      initialThemeMode = ThemeMode.light;
    } else if (themeStr == 'dark') {
      initialThemeMode = ThemeMode.dark;
    } else if (themeStr == 'system') {
      initialThemeMode = ThemeMode.system;
    }

    final langStr = storage.readString(StorageKeys.language) ?? 'en';
    final initialLocale = Locale(langStr);

    return SettingsState(themeMode: initialThemeMode, locale: initialLocale);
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
    await _storage.writeString(StorageKeys.themeMode, modeStr);
    emit(state.copyWith(themeMode: mode));
  }

  /// Update the application's active [Locale] and emits the updated state.
  Future<void> setLocale(Locale locale) async {
    await _storage.writeString(StorageKeys.language, locale.languageCode);
    emit(state.copyWith(locale: locale));
  }
}
