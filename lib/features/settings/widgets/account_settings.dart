import 'dart:async';

import 'package:drop_volley/app/router/route_names.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/extensions/failure_locale_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/core/widgets/app_dialog.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/settings/widgets/delete_account_flow_helper.dart';
import 'package:drop_volley/features/settings/widgets/settings_menu_container.dart';
import 'package:drop_volley/features/settings/widgets/settings_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AccountSettings extends StatelessWidget {
  const AccountSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        final appSnackbar = getIt<SnackbarService>();

        if (state is AuthUnauthenticated) {
          unawaited(appSnackbar.showSuccess(context, locale.loggedOutSuccessfully));
          context.go(RouteNames.login);
        } else if (state is AuthAccountDeleted) {
          unawaited(appSnackbar.showSuccess(context, locale.accountDeletedSuccessfully));
          context.go(RouteNames.login);
        } else if (state is AuthFailure) {
          if (state.failure is SessionExpiredFailure) {
            unawaited(DeleteAccountFlowHelper.promptReauthenticationAndRetry(context));
          } else {
            unawaited(appSnackbar.showError(context, state.failure.localized(locale)));
          }
        }
      },
      builder: (context, state) {
        final isDeleting = state is AuthDeletingAccount;
        final isLoggingOut = state is AuthSigningOut;
        final isBusy = isDeleting || isLoggingOut;

        return SettingsMenuContainer(
          children: [
            Text(
              locale.account.toUpperCase(),
              style: AppFontStyle.captionSmall.copyWith(
                color: colors.contentMuted,
                fontSize: isTablet ? AppSpacing.s12.unscaled : null,
              ),
            ),

            SettingsTile(
              icon: AppIcons.logout,
              title: isLoggingOut ? locale.loggingOut : locale.logout,
              isLoading: isLoggingOut,
              onTap: isBusy
                  ? () {}
                  : () async {
                      final confirmed = await AppDialog.showAppDialog(
                        context: context,
                        title: locale.logoutTitle,
                        message: locale.logoutMessage,
                        confirmButtonLabel: locale.logout,
                      );
                      if (confirmed == true && context.mounted) {
                        context.read<AuthBloc>().add(const SignOutRequested());
                      }
                    },
            ),

            SettingsTile(
              icon: AppIcons.deleteOutline,
              title: isDeleting ? locale.deletingAccount : locale.deleteAccount,
              listTileContentColor: colors.statusError,
              isLoading: isDeleting,
              onTap: isBusy
                  ? () {}
                  : () async {
                      await DeleteAccountFlowHelper.startDeleteAccountFlow(context);
                    },
            ),
          ],
        );
      },
    );
  }
}
