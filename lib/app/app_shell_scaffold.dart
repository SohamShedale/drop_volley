import 'dart:async';

import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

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
    return Scaffold(
      body: navigationShell,
      extendBody: true,
      // ignore: use_decorated_box
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: context.colors.background,
          border: Border(top: BorderSide(color: context.colors.borderSubtle, width: 0.5)),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
            splashFactory: NoSplash.splashFactory,
            highlightColor: Colors.transparent,
            splashColor: Colors.transparent,
          ),
          child: NavigationBar(
            height: AppSpacing.s72,
            indicatorColor: Colors.transparent,
            backgroundColor: context.colors.background,
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: _onTap,
            labelTextStyle: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return AppFontStyle.navigationLabel.copyWith(color: context.colors.primary);
              }

              return AppFontStyle.navigationLabel.copyWith(color: context.colors.contentMuted);
            }),
            destinations: [
              NavigationDestination(
                icon: Icon(AppIcons.sportsTennis, color: context.colors.contentMuted),
                selectedIcon: Icon(AppIcons.sportsTennis, color: context.colors.primary),
                label: context.locale.matches,
              ),
              NavigationDestination(
                icon: Icon(AppIcons.leaderBoardOutline, color: context.colors.contentMuted),
                selectedIcon: Icon(AppIcons.leaderBoardOutline, color: context.colors.primary),
                label: context.locale.rankings,
              ),
              NavigationDestination(
                icon: Icon(AppIcons.starOutline, color: context.colors.contentMuted),
                selectedIcon: Icon(AppIcons.starOutline, color: context.colors.primary),
                label: context.locale.following,
              ),
              NavigationDestination(
                icon: Icon(AppIcons.bookOutline, color: context.colors.contentMuted),
                selectedIcon: Icon(AppIcons.bookOutline, color: context.colors.primary),
                label: context.locale.guide,
              ),
              NavigationDestination(
                icon: Icon(AppIcons.settingsOutline, color: context.colors.contentMuted),
                selectedIcon: Icon(AppIcons.settingsOutline, color: context.colors.primary),
                label: context.locale.settings,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
