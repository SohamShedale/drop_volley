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

    return Center(
      child: Column(
        spacing: AppSpacing.sm,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(locale.unableToLoadTitle, style: AppFontStyle.heading3.copyWith(color: colors.contentPrimary)),

          Text(
            locale.unableToLoadMessage,
            style: AppFontStyle.bodySmall.copyWith(color: colors.contentSecondary),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.md),

          AppButton(
            onTap: () async {
              await handleRefresh(context);
            },
            text: locale.tryAgain,
            icon: Icon(AppIcons.refresh, color: colors.onPrimary),
            backgroundColor: colors.primary,
            textStyle: AppFontStyle.bodyRegular.copyWith(color: colors.onPrimary),
          ),
        ],
      ),
    );
  }
}
