import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:drop_volley/features/matches/presentation/helpers/matches_helpers.dart';
import 'package:flutter/widgets.dart';

class UnableToLoad extends StatelessWidget {
  const UnableToLoad({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    final content = Column(
      spacing: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          locale.unableToLoadTitle,
          style: AppFontStyle.heading3.copyWith(
            color: colors.contentPrimary,
            fontSize: isTablet ? AppSpacing.s18.unscaled : null,
          ),
          textAlign: TextAlign.center,
        ),

        Text(
          locale.unableToLoadMessage,
          style: AppFontStyle.bodySmall.copyWith(
            color: colors.contentSecondary,
            fontSize: isTablet ? AppSpacing.s14.unscaled : null,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),

        AppButton(
          onTap: () async {
            await handleRefresh(context);
          },
          text: locale.tryAgain,
          icon: Icon(AppIcons.refresh, color: colors.onPrimary, size: isTablet ? AppSpacing.s18.unscaled : null),
          backgroundColor: colors.primary,
          padding: isTablet
              ? EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled, vertical: AppSpacing.s12.unscaled)
              : null,
          textStyle: AppFontStyle.bodyRegular.copyWith(
            color: colors.onPrimary,
            fontSize: isTablet ? AppSpacing.s14.unscaled : null,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );

    return Center(
      child: isTablet
          ? ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400.0),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled),
                child: content,
              ),
            )
          : content,
    );
  }
}
