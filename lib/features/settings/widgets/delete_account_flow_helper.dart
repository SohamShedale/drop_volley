import 'package:drop_volley/app/theme/app_colors.dart';
import 'package:drop_volley/core/constants/app_assets.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/auth_provider_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:drop_volley/core/widgets/app_dialog.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

final class DeleteAccountFlowHelper {
  const DeleteAccountFlowHelper._();

  static Future<void> startDeleteAccountFlow(BuildContext context) async {
    final authBloc = context.read<AuthBloc>();
    if (authBloc.state is AuthDeletingAccount || authBloc.state is AuthSigningOut) return;

    final locale = context.locale;
    final colors = context.colors;

    // Direct permanent deletion confirmation dialog
    final confirmed = await AppDialog.showAppDialog(
      context: context,
      title: locale.deleteAccountTitle,
      message: locale.deleteAccountMessage,
      confirmButtonLabel: locale.delete,
      confirmButtonBackgroundColor: colors.statusError,
    );

    if (confirmed != true || !context.mounted) return;

    // Directly request deletion without forcing reauthentication
    authBloc.add(const DeleteAccountRequested());
  }

  /// Fallback reauthentication challenge when the user's session is stale
  /// (e.g. Firebase throws requires-recent-login).
  static Future<void> promptReauthenticationAndRetry(BuildContext context) async {
    final authBloc = context.read<AuthBloc>();
    if (authBloc.state is AuthDeletingAccount || authBloc.state is AuthSigningOut) return;

    final locale = context.locale;
    final colors = context.colors;

    final linkedProviders = authBloc.getLinkedProviders();

    AuthProviderType? selectedProvider;
    if (linkedProviders.length == 1) {
      selectedProvider = linkedProviders.first;
    } else if (linkedProviders.length > 1) {
      selectedProvider = await showProviderSelectionSheet(context, linkedProviders);
      if (selectedProvider == null || !context.mounted) return;
    } else {
      selectedProvider = AuthProviderType.google;
    }

    if (selectedProvider == AuthProviderType.email) {
      final password = await showPasswordVerificationSheet(context);
      if (password == null || password.isEmpty || !context.mounted) return;

      authBloc.add(DeleteAccountRequested(provider: AuthProviderType.email, password: password));
    } else {
      final proceed = await AppDialog.showAppDialog(
        context: context,
        title: locale.verifyIdentityTitle,
        message: locale.verifyIdentityMessage(selectedProvider.displayName),
        confirmButtonLabel: locale.continueText,
        confirmButtonBackgroundColor: colors.primary,
      );

      if (proceed != true || !context.mounted) return;

      authBloc.add(DeleteAccountRequested(provider: selectedProvider));
    }
  }

  static Future<AuthProviderType?> showProviderSelectionSheet(BuildContext context, List<AuthProviderType> providers) {
    final colors = context.colors;
    final locale = context.locale;

    return showModalBottomSheet<AuthProviderType>(
      context: context,
      backgroundColor: colors.background,
      showDragHandle: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg))),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(locale.selectProviderTitle, style: AppFontStyle.heading2.copyWith(color: colors.contentPrimary)),
                SizedBox(height: AppSpacing.xs),
                Text(
                  locale.selectProviderSubtitle,
                  style: AppFontStyle.bodyRegular.copyWith(color: colors.contentSecondary),
                ),
                SizedBox(height: AppSpacing.lg),
                ...providers.map((provider) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: AppSpacing.sm),
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        side: BorderSide(color: colors.borderSubtle),
                      ),
                      tileColor: colors.surfaceDefault,
                      leading: _buildProviderIcon(provider, colors),
                      title: Text(
                        provider.displayName,
                        style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
                      ),
                      trailing: Icon(AppIcons.chevronRightRounded, color: colors.contentMuted),
                      onTap: () => Navigator.of(sheetContext).pop(provider),
                    ),
                  );
                }),
                SizedBox(height: AppSpacing.md),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget _buildProviderIcon(AuthProviderType provider, AppColors colors) {
    switch (provider) {
      case AuthProviderType.google:
        return SvgPicture.asset(AppAssets.googleIcon, width: AppSpacing.lg, height: AppSpacing.lg);
      case AuthProviderType.apple:
        return SvgPicture.asset(
          AppAssets.appleIcon,
          width: AppSpacing.lg,
          height: AppSpacing.lg,
          colorFilter: ColorFilter.mode(colors.contentPrimary, BlendMode.srcIn),
        );
      case AuthProviderType.facebook:
        return SvgPicture.asset(AppAssets.facebookIcon, width: AppSpacing.lg, height: AppSpacing.lg);
      case AuthProviderType.email:
        return Icon(AppIcons.emailOutline, color: colors.contentPrimary, size: AppSpacing.lg);
    }
  }

  static Future<String?> showPasswordVerificationSheet(BuildContext context) {
    final colors = context.colors;

    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: colors.background,
      showDragHandle: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg))),
      builder: (sheetContext) {
        return const _PasswordVerificationSheet();
      },
    );
  }
}

class _PasswordVerificationSheet extends StatefulWidget {
  const _PasswordVerificationSheet();

  @override
  State<_PasswordVerificationSheet> createState() => _PasswordVerificationSheetState();
}

class _PasswordVerificationSheetState extends State<_PasswordVerificationSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _passwordController;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pop(_passwordController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.sm,
        bottom: bottomInset + AppSpacing.xl,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(locale.verifyIdentityTitle, style: AppFontStyle.heading2.copyWith(color: colors.contentPrimary)),
            SizedBox(height: AppSpacing.xs),
            Text(
              locale.verifyPasswordSubtitle,
              style: AppFontStyle.bodyRegular.copyWith(color: colors.contentSecondary),
            ),
            SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              autofocus: true,
              textInputAction: TextInputAction.done,
              style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
              cursorColor: colors.primary,
              onFieldSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                labelText: locale.password,
                labelStyle: AppFontStyle.bodyMedium.copyWith(color: colors.contentMuted),
                filled: true,
                fillColor: colors.surfaceDefault,
                prefixIcon: Icon(Icons.lock_outline, color: colors.contentMuted),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: colors.contentMuted,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: BorderSide(color: colors.borderSubtle),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: BorderSide(color: colors.borderSubtle),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: BorderSide(color: colors.primary, width: 2),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: BorderSide(color: colors.statusError),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: BorderSide(color: colors.statusError, width: 2),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return locale.passwordRequired;
                }
                return null;
              },
            ),
            SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    onTap: () => Navigator.of(context).pop(),
                    text: locale.cancel,
                    textStyle: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
                    backgroundColor: colors.surfaceElevated,
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: AppButton(
                    onTap: _submit,
                    text: locale.delete,
                    textStyle: AppFontStyle.labelLarge.copyWith(color: colors.onPrimary),
                    backgroundColor: colors.statusError,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
