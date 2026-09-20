import 'dart:async';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/core/settings/settings_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(locale.theme, style: AppFontStyle.bodyLarge.copyWith(color: colors.contentPrimary)),
      ),
      body: SafeArea(
        child: BlocBuilder<SettingsCubit, SettingsState>(
          buildWhen: (previous, current) => previous.themeMode != current.themeMode,
          builder: (context, state) {
            final selectedTheme = AppThemesX.fromThemeMode(state.themeMode);

            void onThemeSelected(AppThemes? value) {
              if (value != null) {
                unawaited(context.read<SettingsCubit>().setThemeMode(value.toThemeMode()));
              }
            }

            return RadioGroup<AppThemes>(
              groupValue: selectedTheme,
              onChanged: onThemeSelected,
              child: Column(
                children: [
                  RadioListTile<AppThemes>(
                    value: AppThemes.light,
                    activeColor: colors.primary,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(locale.light, style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary)),
                  ),

                  RadioListTile<AppThemes>(
                    value: AppThemes.dark,
                    activeColor: colors.primary,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(locale.dark, style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary)),
                  ),

                  RadioListTile<AppThemes>(
                    value: AppThemes.system,
                    activeColor: colors.primary,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(locale.system, style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary)),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
