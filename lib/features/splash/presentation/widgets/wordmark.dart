import 'package:drop_volley/core/design_system/app_font_size.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class Wordmark extends StatelessWidget {
  const Wordmark({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final textTheme = Theme.of(context).textTheme;

    final brandStyle = textTheme.displayMedium?.copyWith(
      fontSize: AppFontSize.displayXl,
      height: 1.05,
      color: colors.contentPrimary,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                locale.appNameDrop,
                style: brandStyle?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.2,
                  color: colors.contentPrimary,
                ),
              ),
              Text(
                locale.appNameVolley,
                style: brandStyle?.copyWith(fontWeight: FontWeight.w500, letterSpacing: -0.6, color: colors.primary),
              ),
              SizedBox(width: AppSpacing.s6),
              Container(
                width: AppSpacing.sm,
                height: AppSpacing.sm,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.primary,
                  boxShadow: [
                    BoxShadow(
                      color: colors.primary.withValues(alpha: 0.45),
                      blurRadius: AppSpacing.sm,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.s12),
        Text(
          locale.splashTagline,
          textAlign: TextAlign.center,
          style: textTheme.labelLarge?.copyWith(
            fontSize: AppFontSize.sm,
            fontWeight: FontWeight.w500,
            letterSpacing: 1.8,
            height: 1.3,
            color: colors.contentMuted,
          ),
        ),
      ],
    );
  }
}
