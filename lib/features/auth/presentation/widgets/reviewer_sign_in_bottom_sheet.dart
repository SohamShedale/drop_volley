import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReviewerSignInBottomSheet extends StatefulWidget {
  const ReviewerSignInBottomSheet({super.key});

  static Future<void> show({required BuildContext context, AuthBloc? authBloc}) {
    final bloc = authBloc ?? context.read<AuthBloc>();
    final colors = context.colors;

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: colors.background,
      showDragHandle: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg))),
      builder: (modalContext) {
        return BlocProvider<AuthBloc>.value(value: bloc, child: const ReviewerSignInBottomSheet());
      },
    );
  }

  @override
  State<ReviewerSignInBottomSheet> createState() => _ReviewerSignInBottomSheetState();
}

class _ReviewerSignInBottomSheetState extends State<ReviewerSignInBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
        SignInWithEmailRequested(email: _emailController.text.trim(), password: _passwordController.text),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading && state.provider == AuthProviderType.email;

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
              key: WidgetKeys.reviewerBottomSheet,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(locale.reviewerSignInTitle, style: AppFontStyle.heading2.copyWith(color: colors.contentPrimary)),
                SizedBox(height: AppSpacing.xs),
                Text(
                  locale.reviewerSignInSubtitle,
                  style: AppFontStyle.bodyRegular.copyWith(color: colors.contentSecondary),
                ),
                SizedBox(height: AppSpacing.lg),
                TextFormField(
                  key: WidgetKeys.reviewerEmailField,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
                  cursorColor: colors.primary,
                  enabled: !isLoading,
                  decoration: InputDecoration(
                    labelText: locale.email,
                    labelStyle: AppFontStyle.bodyMedium.copyWith(color: colors.contentMuted),
                    filled: true,
                    fillColor: colors.surfaceDefault,
                    prefixIcon: Icon(AppIcons.emailOutline, color: colors.contentMuted),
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
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return locale.emailRequired;
                    }
                    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                    if (!emailRegex.hasMatch(trimmed)) {
                      return locale.invalidEmail;
                    }
                    return null;
                  },
                ),
                SizedBox(height: AppSpacing.md),
                TextFormField(
                  key: WidgetKeys.reviewerPasswordField,
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.done,
                  style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
                  cursorColor: colors.primary,
                  enabled: !isLoading,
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
                SizedBox(
                  height: AppSpacing.s56,
                  child: ElevatedButton(
                    key: WidgetKeys.reviewerSubmitButton,
                    onPressed: isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
                      disabledBackgroundColor: colors.primary.withAlpha(150),
                    ),
                    child: isLoading
                        ? SizedBox(
                            height: AppSpacing.s20,
                            width: AppSpacing.s20,
                            child: CircularProgressIndicator(
                              key: WidgetKeys.authLoadingIndicator,
                              strokeWidth: 2.5,
                              valueColor: AlwaysStoppedAnimation<Color>(colors.onPrimary),
                            ),
                          )
                        : Text(locale.signIn, style: AppFontStyle.labelLarge.copyWith(color: colors.onPrimary)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
