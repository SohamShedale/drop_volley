import 'dart:async';
import 'dart:io';
import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/share_service.dart';
import 'package:drop_volley/features/settings/widgets/settings_menu_container.dart';
import 'package:drop_volley/features/settings/widgets/settings_tile.dart';
import 'package:material_ui/material_ui.dart';

class AppSettings extends StatelessWidget {
  const AppSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return SettingsMenuContainer(
      children: [
        Text(
          locale.app.toUpperCase(),
          style: AppFontStyle.captionSmall.copyWith(
            color: colors.contentMuted,
            fontSize: isTablet ? AppSpacing.s12.unscaled : null,
          ),
        ),
        SettingsTile(
          icon: AppIcons.share,
          title: locale.shareApp,
          onTap: () {
            unawaited(
              ShareService.shareApp(
                context: context,
                message: locale.shareAppMessage(
                  Platform.isIOS ? AppConstants.appStoreAppLink : AppConstants.playStoreAppLink,
                ),
                subject: locale.shareAppSubject,
              ),
            );
          },
        ),
      ],
    );
  }
}
