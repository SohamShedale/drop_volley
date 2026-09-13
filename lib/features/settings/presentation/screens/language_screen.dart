import 'dart:async';

import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/core/settings/settings_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(locale.language, style: AppFontStyle.bodyLarge.copyWith(color: colors.contentPrimary)),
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
                itemCount: AppLocale.supportedLanguages.length,
                itemBuilder: (context, index) {
                  final language = AppLocale.supportedLanguages[index];

                  return RadioListTile(
                    value: language.code,
                    activeColor: colors.primary,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(
                      language.nativeName,
                      style: AppFontStyle.bodyRegular.copyWith(color: colors.contentPrimary),
                    ),
                    subtitle: Text(
                      '(${language.name})',
                      style: AppFontStyle.captionMedium.copyWith(color: colors.contentMuted),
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
