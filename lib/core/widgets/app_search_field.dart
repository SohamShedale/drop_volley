import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class AppSearchField extends StatelessWidget {
  const AppSearchField({super.key, required this._controller, this.label, this.onChanged});

  final TextEditingController _controller;
  final String? label;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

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
            style: TextStyle(fontSize: isTablet ? AppSpacing.s14.unscaled : null),
            decoration: InputDecoration(
              filled: true,
              fillColor: colors.surfaceDefault,
              contentPadding: isTablet
                  ? EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled, vertical: AppSpacing.s12.unscaled)
                  : null,
              border: OutlineInputBorder(
                borderSide: BorderSide(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
                borderRadius: BorderRadius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
                borderRadius: BorderRadius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
                borderRadius: BorderRadius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg),
              ),
              hintText: label,
              hintStyle: AppFontStyle.bodyMedium.copyWith(
                color: colors.contentMuted,
                fontSize: isTablet ? AppSpacing.s14.unscaled : null,
              ),
              prefixIcon: Icon(
                AppIcons.search,
                color: colors.contentMuted,
                size: isTablet ? AppSpacing.s20.unscaled : null,
              ),
              suffixIcon: hasText
                  ? IconButton(
                      icon: Icon(AppIcons.close, size: isTablet ? AppSpacing.s18.unscaled : null),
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
