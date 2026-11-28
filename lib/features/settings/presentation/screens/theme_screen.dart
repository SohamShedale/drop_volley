import 'dart:async';

import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/core/settings/settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          locale.theme,
          style: AppFontStyle.bodyLarge.copyWith(
            color: colors.contentPrimary,
            fontSize: isTablet ? AppSpacing.s18.unscaled : null,
          ),
        ),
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

            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? AppSpacing.md.unscaled : 0,
                vertical: isTablet ? AppSpacing.sm.unscaled : 0,
              ),
              child: RadioGroup<AppThemes>(
                groupValue: selectedTheme,
                onChanged: onThemeSelected,
                child: Column(
                  children: [
                    RadioListTile<AppThemes>(
                      value: AppThemes.light,
                      activeColor: colors.primary,
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: isTablet
                          ? EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled, vertical: AppSpacing.xs.unscaled)
                          : null,
                      title: Text(
                        locale.light,
                        style: AppFontStyle.bodyMedium.copyWith(
                          color: colors.contentPrimary,
                          fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                        ),
                      ),
                    ),

                    RadioListTile<AppThemes>(
                      value: AppThemes.dark,
                      activeColor: colors.primary,
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: isTablet
                          ? EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled, vertical: AppSpacing.xs.unscaled)
                          : null,
                      title: Text(
                        locale.dark,
                        style: AppFontStyle.bodyMedium.copyWith(
                          color: colors.contentPrimary,
                          fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                        ),
                      ),
                    ),

                    RadioListTile<AppThemes>(
                      value: AppThemes.system,
                      activeColor: colors.primary,
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: isTablet
                          ? EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled, vertical: AppSpacing.xs.unscaled)
                          : null,
                      title: Text(
                        locale.system,
                        style: AppFontStyle.bodyMedium.copyWith(
                          color: colors.contentPrimary,
                          fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
