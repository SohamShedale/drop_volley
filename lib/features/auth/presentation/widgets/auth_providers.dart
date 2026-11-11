import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:flutter/material.dart';

class AuthProviders extends StatelessWidget {
  const AuthProviders({
    super.key,
    required this.dividerLabel,
    required this.dividerStyle,
    required this.dividerColor,
    required this.showApple,
    required this.appleButton,
    required this.googleButton,
    required this.facebookButton,
    this.reviewerButton,
  });

  final String dividerLabel;
  final TextStyle dividerStyle;
  final Color dividerColor;
  final bool showApple;
  final Widget appleButton;
  final Widget googleButton;
  final Widget facebookButton;
  final Widget? reviewerButton;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.s12,
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: dividerColor, thickness: 1.5)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              child: Text(dividerLabel, style: dividerStyle),
            ),
            Expanded(child: Divider(color: dividerColor, thickness: 1.5)),
          ],
        ),
        if (showApple) appleButton,
        googleButton,
        facebookButton,
        ?reviewerButton,
      ],
    );
  }
}
