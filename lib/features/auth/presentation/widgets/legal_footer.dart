import 'dart:async';

import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/utils/launch_web_page.dart';
import 'package:material_ui/material_ui.dart';

class LegalFooter extends StatelessWidget {
  const LegalFooter({
    super.key,
    required this.acknowledge,
    required this.terms,
    required this.privacy,
    required this.mutedStyle,
    required this.linkStyle,
    required this.accentColor,
  });

  final String acknowledge;
  final String terms;
  final String privacy;
  final TextStyle mutedStyle;
  final TextStyle linkStyle;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    final linkButtonStyle = TextButton.styleFrom(
      minimumSize: Size.zero,
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
        vertical: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs,
      ),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );

    final resolvedMutedStyle = isTablet ? mutedStyle.copyWith(fontSize: AppSpacing.s12.unscaled) : mutedStyle;
    final resolvedLinkStyle = isTablet ? linkStyle.copyWith(fontSize: AppSpacing.s12.unscaled) : linkStyle;

    return Column(
      children: [
        Text(acknowledge, style: resolvedMutedStyle, textAlign: TextAlign.center),
        SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                unawaited(launchWebPage(context, AppConstants.termsOfServiceWebPageUrl));
              },
              style: linkButtonStyle,
              child: Text(terms, style: resolvedLinkStyle),
            ),
            Container(
              width: isTablet ? AppSpacing.xs.unscaled : AppRadius.xs,
              height: isTablet ? AppSpacing.xs.unscaled : AppRadius.xs,
              decoration: BoxDecoration(color: accentColor, shape: BoxShape.circle),
            ),
            TextButton(
              onPressed: () {
                unawaited(launchWebPage(context, AppConstants.privacyPolicyWebPageUrl));
              },
              style: linkButtonStyle,
              child: Text(privacy, style: resolvedLinkStyle),
            ),
          ],
        ),
      ],
    );
  }
}
