import 'dart:async';

import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/router/route_names.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/core/settings/settings_state.dart';
import 'package:drop_volley/features/settings/widgets/settings_menu_container.dart';
import 'package:drop_volley/features/settings/widgets/settings_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class PreferencesSettings extends StatelessWidget {
  const PreferencesSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return SettingsMenuContainer(
      children: [
        Text(
          locale.preferences.toUpperCase(),
          style: AppFontStyle.captionSmall.copyWith(
            color: colors.contentMuted,
            fontSize: isTablet ? AppSpacing.s12.unscaled : null,
          ),
        ),

        BlocSelector<SettingsCubit, SettingsState, ThemeMode>(
          selector: (state) => state.themeMode,
          builder: (context, theme) {
            return SettingsTile(
              onTap: () {
                unawaited(context.pushNamed(RouteNames.theme));
              },
              icon: AppIcons.contrast,
              title: locale.themes,
              value: theme.localizedName(context),
            );
          },
        ),

        BlocSelector<SettingsCubit, SettingsState, Locale>(
          selector: (state) => state.locale,
          builder: (context, appLocale) {
            final currentLanguage = AppLocale.getLanguageByCode(appLocale.languageCode);

            return SettingsTile(
              onTap: () {
                unawaited(context.pushNamed(RouteNames.language));
              },
              icon: AppIcons.language,
              title: locale.language,
              value: currentLanguage.nativeName,
            );
          },
        ),

        // SettingsTile(icon: AppIcons.notificationsActiveOutlined, title: locale.notification, onTap: () {}),
      ],
    );
  }
}
