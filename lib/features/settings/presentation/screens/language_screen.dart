import 'dart:async';

import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/core/settings/settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          locale.language,
          style: AppFontStyle.bodyLarge.copyWith(
            color: colors.contentPrimary,
            fontSize: isTablet ? AppSpacing.s18.unscaled : null,
          ),
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<SettingsCubit, SettingsState>(
          buildWhen: (previous, current) => previous.locale != current.locale,
          builder: (context, state) {
            return RadioGroup<String>(
              onChanged: (String? newLanguageCode) {
                if (newLanguageCode != null) {
                  unawaited(context.read<SettingsCubit>().setLocale(Locale(newLanguageCode)));
                }
              },
              groupValue: state.locale.languageCode,
              child: ListView.builder(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? AppSpacing.md.unscaled : 0,
                  vertical: isTablet ? AppSpacing.sm.unscaled : 0,
                ),
                itemCount: AppLocale.supportedLanguages.length,
                itemBuilder: (context, index) {
                  final language = AppLocale.supportedLanguages[index];

                  return RadioListTile(
                    value: language.code,
                    activeColor: colors.primary,
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: isTablet
                        ? EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled, vertical: AppSpacing.xs.unscaled)
                        : null,
                    title: Text(
                      language.nativeName,
                      style: AppFontStyle.bodyRegular.copyWith(
                        color: colors.contentPrimary,
                        fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                      ),
                    ),
                    subtitle: Text(
                      '(${language.name})',
                      style: AppFontStyle.captionMedium.copyWith(
                        color: colors.contentMuted,
                        fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
