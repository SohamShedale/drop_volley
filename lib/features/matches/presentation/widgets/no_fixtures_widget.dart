import 'package:drop_volley/app/router/navigation_shell_scope.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:flutter/widgets.dart';

class NoFixturesWidget extends StatelessWidget {
  const NoFixturesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    return Center(
      child: Column(
        spacing: AppSpacing.sm,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(locale.noMatchesTitle, style: AppFontStyle.heading3.copyWith(color: colors.contentPrimary)),

          Text(
            locale.noMatchesDescription,
            style: AppFontStyle.bodySmall.copyWith(color: colors.contentSecondary),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.md),

          AppButton(
            onTap: () => NavigationShellScope.of(context).goBranch(2),
            icon: Icon(AppIcons.personAddOutline, color: colors.onPrimary),
            text: locale.followPlayersAndTours,
            backgroundColor: colors.primary,
            textStyle: AppFontStyle.bodyRegular.copyWith(color: colors.onPrimary),
          ),
          AppButton(
            onTap: () => NavigationShellScope.of(context).goBranch(1),
            text: locale.browseRankings,
            backgroundColor: colors.surfaceElevated,
            textStyle: AppFontStyle.bodyRegular.copyWith(color: colors.contentSecondary),
          ),
        ],
      ),
    );
  }
}
