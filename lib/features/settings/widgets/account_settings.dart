import 'dart:async';

import 'package:drop_volley/app/router/route_names.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/failure_locale_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/core/widgets/app_dialog.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/settings/widgets/settings_menu_container.dart';
import 'package:drop_volley/features/settings/widgets/settings_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AccountSettings extends StatelessWidget {
  const AccountSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        final appSnackbar = getIt<SnackbarService>();

        if (state is AuthUnauthenticated) {
          unawaited(appSnackbar.showSuccess(context, locale.loggedOutSuccessfully));
          context.go(RouteNames.login);
        } else if (state is AuthAccountDeleted) {
          unawaited(appSnackbar.showSuccess(context, locale.accountDeletedSuccessfully));
          context.go(RouteNames.login);
        } else if (state is AuthFailure) {
          unawaited(appSnackbar.showError(context, state.failure.localized(locale)));
        }
      },
      child: SettingsMenuContainer(
        children: [
          Text(locale.account.toUpperCase(), style: AppFontStyle.captionSmall.copyWith(color: colors.contentMuted)),

          SettingsTile(
            icon: AppIcons.logout,
            title: locale.logout,
            onTap: () async {
              final confirmed = await AppDialog.showAppDialog(
                context: context,
                title: locale.logoutTitle,
                message: locale.logoutMessage,
                confirmButtonLabel: locale.logout,
              );
              if (confirmed == true && context.mounted) {
                context.read<AuthBloc>().add(SignOutRequested());
              }
            },
          ),

          SettingsTile(
            icon: AppIcons.deleteOutline,
            title: locale.deleteAccount,
            listTileContentColor: colors.statusError,
            onTap: () async {
              final confirmed = await AppDialog.showAppDialog(
                context: context,
                title: locale.deleteAccountTitle,
                message: locale.deleteAccountMessage,
                confirmButtonLabel: locale.delete,
                confirmButtonBackgroundColor: colors.statusError,
              );
              if (confirmed == true && context.mounted) {
                context.read<AuthBloc>().add(DeleteAccountRequested());
              }
            },
          ),
        ],
      ),
    );
  }
}
