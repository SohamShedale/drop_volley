import 'dart:async';

import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/utils/launch_web_page.dart';
import 'package:flutter/material.dart';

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
    final linkButtonStyle = TextButton.styleFrom(
      minimumSize: Size.zero,
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );

    return Column(
      children: [
        Text(acknowledge, style: mutedStyle, textAlign: TextAlign.center),
        SizedBox(height: AppSpacing.xs),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                unawaited(launchWebPage(context, AppConstants.termsOfServiceWebPageUrl));
              },
              style: linkButtonStyle,
              child: Text(terms, style: linkStyle),
            ),
            Container(
              width: AppRadius.xs,
              height: AppRadius.xs,
              decoration: BoxDecoration(color: accentColor, shape: BoxShape.circle),
            ),
            TextButton(
              onPressed: () {
                unawaited(launchWebPage(context, AppConstants.privacyPolicyWebPageUrl));
              },
              style: linkButtonStyle,
              child: Text(privacy, style: linkStyle),
            ),
          ],
        ),
      ],
    );
  }
}
