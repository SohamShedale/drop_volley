import 'dart:async';

import 'package:drop_volley/core/design_system/app_font_size.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AppShellScaffold extends StatelessWidget {
  const AppShellScaffold({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTap(int index) {
    if (index != navigationShell.currentIndex) {
      unawaited(HapticFeedback.selectionClick());
    }
    navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final mediaQuery = MediaQuery.of(context);
    final shortestSide = mediaQuery.size.shortestSide;
    final isTablet = shortestSide >= 600;

    // Responsive dimensions:
    // On phones: maintain existing design tokens and proportions (72 height, 24 icon, ~10.5sp label).
    // On tablets: clamp dimensions so ScreenUtil's width scaling does not blow up the navigation bar.
    final navBarHeight = isTablet ? AppSpacing.s76.unscaled : AppSpacing.s72.clamp(68.0, 74.0);
    final iconSize = isTablet ? AppSpacing.s28.unscaled : AppSpacing.lg;
    final labelFontSize = isTablet ? AppSpacing.s12.unscaled : AppFontSize.xs.clamp(10.0, 11.5);

    final navBar = Theme(
      data: Theme.of(context).copyWith(
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
      ),
      child: NavigationBar(
        height: navBarHeight,
        indicatorColor: Colors.transparent,
        backgroundColor: colors.background,
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onTap,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final color = states.contains(WidgetState.selected) ? colors.primary : colors.contentMuted;

          return AppFontStyle.navigationLabel.copyWith(color: color, fontSize: labelFontSize);
        }),
        destinations: [
          NavigationDestination(
            icon: Icon(AppIcons.sportsTennis, color: colors.contentMuted, size: iconSize),
            selectedIcon: Icon(AppIcons.sportsTennis, color: colors.primary, size: iconSize),
            label: locale.matches,
          ),
          NavigationDestination(
            icon: Icon(AppIcons.leaderBoardOutline, color: colors.contentMuted, size: iconSize),
            selectedIcon: Icon(AppIcons.leaderBoardOutline, color: colors.primary, size: iconSize),
            label: locale.rankings,
          ),
          NavigationDestination(
            icon: Icon(AppIcons.starOutline, color: colors.contentMuted, size: iconSize),
            selectedIcon: Icon(AppIcons.starOutline, color: colors.primary, size: iconSize),
            label: locale.following,
          ),
          NavigationDestination(
            icon: Icon(AppIcons.bookOutline, color: colors.contentMuted, size: iconSize),
            selectedIcon: Icon(AppIcons.bookOutline, color: colors.primary, size: iconSize),
            label: locale.guide,
          ),
          NavigationDestination(
            icon: Icon(AppIcons.settingsOutline, color: colors.contentMuted, size: iconSize),
            selectedIcon: Icon(AppIcons.settingsOutline, color: colors.primary, size: iconSize),
            label: locale.settings,
          ),
        ],
      ),
    );

    return Scaffold(
      body: navigationShell,
      // ignore: use_decorated_box
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: colors.background,
          border: Border(top: BorderSide(color: colors.borderSubtle, width: 0.5)),
        ),
        child: isTablet
            ? Align(
                alignment: Alignment.bottomCenter,
                heightFactor: 1.0,
                child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 640.0), child: navBar),
              )
            : navBar,
      ),
    );
  }
}
