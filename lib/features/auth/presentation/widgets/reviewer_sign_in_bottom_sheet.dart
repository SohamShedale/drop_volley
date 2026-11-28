import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ReviewerSignInBottomSheet extends StatefulWidget {
  const ReviewerSignInBottomSheet({super.key});

  static Future<void> show({required BuildContext context, AuthBloc? authBloc}) {
    final bloc = authBloc ?? context.read<AuthBloc>();
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      useRootNavigator: true,
      backgroundColor: isTablet ? Colors.transparent : colors.background,
      showDragHandle: !isTablet,
      shape: isTablet
          ? null
          : RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg))),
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
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading && state.provider == AuthProviderType.email;

        final sheetContent = SingleChildScrollView(
          padding: EdgeInsets.only(
            left: isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg,
            right: isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg,
            top: isTablet ? AppSpacing.md.unscaled : AppSpacing.sm,
            bottom: bottomInset + (isTablet ? AppSpacing.lg.unscaled : AppSpacing.xl),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              key: WidgetKeys.reviewerBottomSheet,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (isTablet) ...[
                  Center(
                    child: Container(
                      width: AppSpacing.s36.unscaled,
                      height: AppSpacing.xs.unscaled,
                      decoration: BoxDecoration(
                        color: colors.borderDefault,
                        borderRadius: BorderRadius.circular(AppSpacing.xs.unscaled),
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.md.unscaled),
                ],
                Text(
                  locale.reviewerSignInTitle,
                  style: AppFontStyle.heading2.copyWith(
                    color: colors.contentPrimary,
                    fontSize: isTablet ? AppSpacing.s20.unscaled : null,
                  ),
                ),
                SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
                Text(
                  locale.reviewerSignInSubtitle,
                  style: AppFontStyle.bodyRegular.copyWith(
                    color: colors.contentSecondary,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                ),
                SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),
                TextFormField(
                  key: WidgetKeys.reviewerEmailField,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  style: AppFontStyle.bodyMedium.copyWith(
                    color: colors.contentPrimary,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                  cursorColor: colors.primary,
                  enabled: !isLoading,
                  decoration: InputDecoration(
                    labelText: locale.email,
                    labelStyle: AppFontStyle.bodyMedium.copyWith(
                      color: colors.contentMuted,
                      fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                    ),
                    filled: true,
                    fillColor: colors.surfaceDefault,
                    prefixIcon: Icon(
                      AppIcons.emailOutline,
                      color: colors.contentMuted,
                      size: isTablet ? AppSpacing.s20.unscaled : null,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                      borderSide: BorderSide(color: colors.borderSubtle),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                      borderSide: BorderSide(color: colors.borderSubtle),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                      borderSide: BorderSide(color: colors.primary, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                      borderSide: BorderSide(color: colors.statusError),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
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
                SizedBox(height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.md),
                TextFormField(
                  key: WidgetKeys.reviewerPasswordField,
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.done,
                  style: AppFontStyle.bodyMedium.copyWith(
                    color: colors.contentPrimary,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                  cursorColor: colors.primary,
                  enabled: !isLoading,
                  onFieldSubmitted: (_) => _submit(),
                  decoration: InputDecoration(
                    labelText: locale.password,
                    labelStyle: AppFontStyle.bodyMedium.copyWith(
                      color: colors.contentMuted,
                      fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                    ),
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
                      borderSide: BorderSide(color: colors.borderSubtle),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                      borderSide: BorderSide(color: colors.borderSubtle),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                      borderSide: BorderSide(color: colors.primary, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                      borderSide: BorderSide(color: colors.statusError),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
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
                SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),
                SizedBox(
                  height: isTablet ? AppSpacing.s52.unscaled : AppSpacing.s56,
                  child: ElevatedButton(
                    key: WidgetKeys.reviewerSubmitButton,
                    onPressed: isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                      ),
                      disabledBackgroundColor: colors.primary.withAlpha(150),
                    ),
                    child: isLoading
                        ? SizedBox(
                            height: isTablet ? AppSpacing.s20.unscaled : AppSpacing.s20,
                            width: isTablet ? AppSpacing.s20.unscaled : AppSpacing.s20,
                            child: CircularProgressIndicator(
                              key: WidgetKeys.authLoadingIndicator,
                              strokeWidth: 2.5,
                              valueColor: AlwaysStoppedAnimation<Color>(colors.onPrimary),
                            ),
                          )
                        : Text(
                            locale.signIn,
                            style: AppFontStyle.labelLarge.copyWith(
                              color: colors.onPrimary,
                              fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        );

        if (isTablet) {
          return Align(
            alignment: Alignment.bottomCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420.0),
              child: Material(
                color: colors.background,
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.vertical(top: Radius.circular(AppSpacing.lg.unscaled)),
                child: sheetContent,
              ),
            ),
          );
        }

        return sheetContent;
      },
    );
  }
}
