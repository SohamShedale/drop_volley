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
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    final content = Column(
      spacing: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          locale.noMatchesTitle,
          style: AppFontStyle.heading3.copyWith(
            color: colors.contentPrimary,
            fontSize: isTablet ? AppSpacing.s18.unscaled : null,
          ),
          textAlign: TextAlign.center,
        ),

        Text(
          locale.noMatchesDescription,
          style: AppFontStyle.bodySmall.copyWith(
            color: colors.contentSecondary,
            fontSize: isTablet ? AppSpacing.s14.unscaled : null,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),

        AppButton(
          onTap: () => NavigationShellScope.of(context).goBranch(2),
          icon: Icon(
            AppIcons.personAddOutline,
            color: colors.onPrimary,
            size: isTablet ? AppSpacing.s18.unscaled : null,
          ),
          text: locale.followPlayersAndTours,
          backgroundColor: colors.primary,
          padding: isTablet
              ? EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled, vertical: AppSpacing.s12.unscaled)
              : null,
          textStyle: AppFontStyle.bodyRegular.copyWith(
            color: colors.onPrimary,
            fontSize: isTablet ? AppSpacing.s14.unscaled : null,
            fontWeight: FontWeight.w600,
          ),
        ),
        AppButton(
          onTap: () => NavigationShellScope.of(context).goBranch(1),
          text: locale.browseRankings,
          backgroundColor: colors.surfaceElevated,
          padding: isTablet
              ? EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled, vertical: AppSpacing.s12.unscaled)
              : null,
          textStyle: AppFontStyle.bodyRegular.copyWith(
            color: colors.contentSecondary,
            fontSize: isTablet ? AppSpacing.s14.unscaled : null,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );

    return Center(
      child: isTablet
          ? ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400.0),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled),
                child: content,
              ),
            )
          : content,
    );
  }
}
