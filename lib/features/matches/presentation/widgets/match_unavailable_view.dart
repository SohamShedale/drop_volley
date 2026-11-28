import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MatchUnavailableView extends StatelessWidget {
  const MatchUnavailableView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          locale.matchDetails,
          style: AppFontStyle.bodyLarge.copyWith(
            color: colors.contentPrimary,
            fontSize: isTablet ? AppSpacing.s18.unscaled : null,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(isTablet ? AppSpacing.xl.unscaled : AppSpacing.xl),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: isTablet ? AppSpacing.s400.unscaled : double.infinity),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg),
                  decoration: BoxDecoration(color: colors.surfaceDefault, shape: BoxShape.circle),
                  child: Icon(
                    AppIcons.sportsTennis,
                    size: isTablet ? AppSpacing.xxl.unscaled : 48,
                    color: colors.contentMuted,
                  ),
                ),
                SizedBox(height: isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg),
                Text(
                  locale.detailsUnavailableTitle,
                  style: AppFontStyle.labelLarge.copyWith(
                    color: colors.contentPrimary,
                    fontSize: isTablet ? AppSpacing.s18.unscaled : null,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
                Text(
                  locale.detailsUnavailableDescription,
                  style: AppFontStyle.bodyMedium.copyWith(
                    color: colors.contentMuted,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: isTablet ? AppSpacing.xl.unscaled : AppSpacing.xl),
                AppButton(
                  onTap: () {
                    if (context.canPop()) {
                      context.pop();
                    }
                  },
                  backgroundColor: colors.primary,
                  textStyle: AppFontStyle.bodyMedium.copyWith(
                    color: colors.onPrimary,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                  padding: isTablet
                      ? EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled, vertical: AppSpacing.s12.unscaled)
                      : null,
                  icon: Icon(
                    AppIcons.arrowBack,
                    color: colors.onPrimary,
                    size: isTablet ? AppSpacing.s18.unscaled : null,
                  ),
                  text: locale.goBack,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
