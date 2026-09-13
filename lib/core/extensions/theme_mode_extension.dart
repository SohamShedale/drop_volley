import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:flutter/material.dart';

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
