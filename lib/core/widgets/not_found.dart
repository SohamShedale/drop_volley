import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class NotFound extends StatelessWidget {
  const NotFound({super.key, required this.iconData, required this.title, this.message, this.iconColor});

  final IconData iconData;
  final Color? iconColor;
  final String title;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),
              child: Center(
                child: Column(
                  spacing: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12),
                      decoration: BoxDecoration(color: colors.surfaceElevated, shape: BoxShape.circle),
                      child: Icon(
                        iconData,
                        color: iconColor ?? colors.primary,
                        size: isTablet ? AppSpacing.xxl.unscaled : null,
                      ),
                    ),
                    Text(
                      title,
                      style: AppFontStyle.heading3.copyWith(
                        color: colors.contentPrimary,
                        fontSize: isTablet ? AppSpacing.s18.unscaled : null,
                      ),
                    ),
                    if (message != null)
                      Text(
                        message!,
                        style: AppFontStyle.bodySmall.copyWith(
                          color: colors.contentSecondary,
                          fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                        ),
                        textAlign: TextAlign.center,
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
