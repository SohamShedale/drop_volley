import 'dart:async';

import 'package:drop_volley/app/router/route_names.dart';
import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/utils/launch_web_page.dart';
import 'package:drop_volley/features/settings/widgets/settings_menu_container.dart';
import 'package:drop_volley/features/settings/widgets/settings_tile.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SupportAndPrivacySettings extends StatelessWidget {
  const SupportAndPrivacySettings({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;
    return SettingsMenuContainer(
      children: [
        Text(
          locale.supportAndPrivacy.toUpperCase(),
          style: AppFontStyle.captionSmall.copyWith(
            color: colors.contentMuted,
            fontSize: isTablet ? AppSpacing.s12.unscaled : null,
          ),
        ),

        SettingsTile(
          icon: AppIcons.privacyTipOutline,
          title: locale.privacyPolicy,
          onTap: () {
            unawaited(launchWebPage(context, AppConstants.privacyPolicyWebPageUrl));
          },
        ),

        // SettingsTile(icon: AppIcons.helpOutline, title: locale.faq, onTap: () {}),
        SettingsTile(
          icon: AppIcons.emailOutline,
          title: locale.contactUs,
          onTap: () {
            unawaited(context.pushNamed(RouteNames.contactUs));
          },
        ),
      ],
    );
  }
}
