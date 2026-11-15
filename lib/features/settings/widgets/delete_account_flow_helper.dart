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
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return showModalBottomSheet<AuthProviderType>(
      context: context,
      backgroundColor: colors.background,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg,
              vertical: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  locale.selectProviderTitle,
                  style: AppFontStyle.heading2.copyWith(
                    color: colors.contentPrimary,
                    fontSize: isTablet ? AppSpacing.s18.unscaled : null,
                  ),
                ),
                SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
                Text(
                  locale.selectProviderSubtitle,
                  style: AppFontStyle.bodyRegular.copyWith(
                    color: colors.contentSecondary,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                ),
                SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),
                ...providers.map((provider) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                        side: BorderSide(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
                      ),
                      tileColor: colors.surfaceDefault,
                      contentPadding: isTablet
                          ? EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled, vertical: AppSpacing.xs.unscaled)
                          : null,
                      leading: _buildProviderIcon(provider, colors, isTablet),
                      title: Text(
                        provider.displayName,
                        style: AppFontStyle.bodyMedium.copyWith(
                          color: colors.contentPrimary,
                          fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                        ),
                      ),
                      trailing: Icon(
                        AppIcons.chevronRightRounded,
                        color: colors.contentMuted,
                        size: isTablet ? AppSpacing.lg.unscaled : null,
                      ),
                      onTap: () => Navigator.of(sheetContext).pop(provider),
                    ),
                  );
                }),
                SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget _buildProviderIcon(AuthProviderType provider, AppColors colors, [bool isTablet = false]) {
    final iconSize = isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg;

    switch (provider) {
      case AuthProviderType.google:
        return SvgPicture.asset(AppAssets.googleIcon, width: iconSize, height: iconSize);
      case AuthProviderType.apple:
        return SvgPicture.asset(
          AppAssets.appleIcon,
          width: iconSize,
          height: iconSize,
          colorFilter: ColorFilter.mode(colors.contentPrimary, BlendMode.srcIn),
        );
      case AuthProviderType.facebook:
        return SvgPicture.asset(AppAssets.facebookIcon, width: iconSize, height: iconSize);
      case AuthProviderType.email:
        return Icon(AppIcons.emailOutline, color: colors.contentPrimary, size: iconSize);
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
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        left: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg,
        right: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg,
        top: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
        bottom: bottomInset + (isTablet ? AppSpacing.lg.unscaled : AppSpacing.xl),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              locale.verifyIdentityTitle,
              style: AppFontStyle.heading2.copyWith(
                color: colors.contentPrimary,
                fontSize: isTablet ? AppSpacing.s18.unscaled : null,
              ),
            ),
            SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
            Text(
              locale.verifyPasswordSubtitle,
              style: AppFontStyle.bodyRegular.copyWith(
                color: colors.contentSecondary,
                fontSize: isTablet ? AppSpacing.s14.unscaled : null,
              ),
            ),
            SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),
            TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              autofocus: true,
              textInputAction: TextInputAction.done,
              style: AppFontStyle.bodyMedium.copyWith(
                color: colors.contentPrimary,
                fontSize: isTablet ? AppSpacing.s14.unscaled : null,
              ),
              cursorColor: colors.primary,
              onFieldSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                labelText: locale.password,
                labelStyle: AppFontStyle.bodyMedium.copyWith(
                  color: colors.contentMuted,
                  fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                ),
                contentPadding: isTablet
                    ? EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled, vertical: AppSpacing.s12.unscaled)
                    : null,
                filled: true,
                fillColor: colors.surfaceDefault,
                prefixIcon: Icon(
                  Icons.lock_outline,
                  color: colors.contentMuted,
                  size: isTablet ? AppSpacing.s20.unscaled : null,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: colors.contentMuted,
                    size: isTablet ? AppSpacing.s20.unscaled : null,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                  borderSide: BorderSide(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                  borderSide: BorderSide(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                  borderSide: BorderSide(color: colors.primary, width: AppSpacing.xxs.unscaled),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                  borderSide: BorderSide(color: colors.statusError, width: AppSpacing.xxs.unscaled),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                  borderSide: BorderSide(color: colors.statusError, width: AppSpacing.xxs.unscaled),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return locale.passwordRequired;
                }
                return null;
              },
            ),
            SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    onTap: () => Navigator.of(context).pop(),
                    text: locale.cancel,
                    padding: isTablet ? EdgeInsets.symmetric(vertical: AppSpacing.sm.unscaled) : null,
                    textStyle: AppFontStyle.bodyMedium.copyWith(
                      color: colors.contentPrimary,
                      fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                    ),
                    backgroundColor: colors.surfaceElevated,
                  ),
                ),
                SizedBox(width: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
                Expanded(
                  child: AppButton(
                    onTap: _submit,
                    text: locale.delete,
                    padding: isTablet ? EdgeInsets.symmetric(vertical: AppSpacing.sm.unscaled) : null,
                    textStyle: AppFontStyle.labelLarge.copyWith(
                      color: colors.onPrimary,
                      fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                    ),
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
