import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/settings/widgets/settings_menu_container.dart';
import 'package:drop_volley/features/settings/widgets/settings_tile.dart';
import 'package:flutter/material.dart';

class AccountSettings extends StatelessWidget {
  const AccountSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    return SettingsMenuContainer(
      children: [
        Text(locale.account.toUpperCase(), style: AppFontStyle.captionSmall.copyWith(color: colors.contentMuted)),
        SettingsTile(icon: AppIcons.logout, title: locale.logout, onTap: () {}),
        SettingsTile(
          icon: AppIcons.deleteOutline,
          title: locale.deleteAccount,
          onTap: () {},
          listTileContentColor: colors.statusError,
        ),
      ],
    );
  }
}
