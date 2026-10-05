import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';

class AppSearchField extends StatelessWidget {
  const AppSearchField({super.key, required this._controller, this.label, this.onChanged});

  final TextEditingController _controller;
  final String? label;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return ListenableBuilder(
      listenable: _controller,
      builder: (context, child) {
        final hasText = _controller.text.isNotEmpty;

        return TextSelectionTheme(
          data: TextSelectionThemeData(
            selectionColor: colors.primary.withAlpha(50),
            selectionHandleColor: colors.primary,
          ),
          child: TextField(
            controller: _controller,
            onChanged: onChanged,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.search,
            cursorColor: colors.primary,

            decoration: InputDecoration(
              filled: true,
              fillColor: colors.surfaceDefault,
              border: OutlineInputBorder(
                borderSide: BorderSide(color: colors.borderSubtle, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: colors.borderSubtle, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: colors.borderSubtle, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              hintText: label,
              hintStyle: AppFontStyle.bodyMedium.copyWith(color: colors.contentMuted),
              prefixIcon: Icon(AppIcons.search, color: colors.contentMuted),
              suffixIcon: hasText
                  ? IconButton(
                      icon: Icon(AppIcons.close),
                      onPressed: () {
                        _controller.clear();
                        onChanged?.call('');
                      },
                    )
                  : null,
            ),
          ),
        );
      },
    );
  }
}
