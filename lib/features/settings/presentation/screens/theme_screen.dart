import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(locale.theme, style: AppFontStyle.bodyLarge.copyWith(color: colors.contentPrimary)),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Column(),
        ),
      ),
    );
  }
}
