import 'dart:async';

import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/share_service.dart';
import 'package:drop_volley/features/settings/widgets/preferences_settings.dart';
import 'package:drop_volley/features/settings/widgets/settings_menu_container.dart';
import 'package:drop_volley/features/settings/widgets/settings_tile.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    return Scaffold(
      appBar: AppBar(
        title: Text(locale.settings, style: AppFontStyle.bodyLarge.copyWith(color: colors.contentPrimary)),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: SingleChildScrollView(
            child: Column(
              spacing: AppSpacing.lg,
              children: [
                const PreferencesSettings(),

                SettingsMenuContainer(
                  children: [
                    Text(
                      locale.app.toUpperCase(),
                      style: AppFontStyle.captionSmall.copyWith(color: colors.contentMuted),
                    ),
                    SettingsTile(
                      icon: AppIcons.share,
                      title: locale.shareApp,
                      onTap: () {
                        // TODO: Change message and subject for sharing app.
                        unawaited(
                          ShareService.shareApp(
                            context: context,
                            message: locale.shareAppMessage,
                            subject: locale.shareAppSubject,
                          ),
                        );
                      },
                    ),
                  ],
                ),

                SettingsMenuContainer(
                  children: [
                    Text(
                      locale.supportAndPrivacy.toUpperCase(),
                      style: AppFontStyle.captionSmall.copyWith(color: colors.contentMuted),
                    ),

                    SettingsTile(icon: AppIcons.privacyTipOutline, title: locale.privacyPolicy, onTap: () {}),
                    SettingsTile(icon: AppIcons.helpOutline, title: locale.faq, onTap: () {}),
                    SettingsTile(icon: AppIcons.emailOutline, title: locale.contactUs, onTap: () {}),
                  ],
                ),

                SettingsMenuContainer(
                  children: [
                    Text(
                      locale.account.toUpperCase(),
                      style: AppFontStyle.captionSmall.copyWith(color: colors.contentMuted),
                    ),
                    SettingsTile(icon: AppIcons.logout, title: locale.logout, onTap: () {}),
                    SettingsTile(
                      icon: AppIcons.deleteOutline,
                      title: locale.deleteAccount,
                      onTap: () {},
                      listTileContentColor: colors.statusError,
                    ),
                  ],
                ),

                SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
