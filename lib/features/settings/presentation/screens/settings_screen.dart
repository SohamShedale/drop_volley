import 'package:drop_volley/app/router/navigation_shell_scope.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/settings/widgets/account_settings.dart';
import 'package:drop_volley/features/settings/widgets/app_settings.dart';
import 'package:drop_volley/features/settings/widgets/preferences_settings.dart';
import 'package:drop_volley/features/settings/widgets/support_and_privacy_settings.dart';
import 'package:material_ui/material_ui.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          locale.settings,
          style: AppFontStyle.bodyLarge.copyWith(
            color: colors.contentPrimary,
            fontSize: isTablet ? AppSpacing.s18.unscaled : null,
          ),
        ),
      ),
      body: SafeArea(
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) return;
            NavigationShellScope.of(context).goBranch(0);
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),
            child: SingleChildScrollView(
              child: Column(
                spacing: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg,
                children: [
                  const PreferencesSettings(),

                  const AppSettings(),

                  const SupportAndPrivacySettings(),

                  const AccountSettings(),

                  SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
