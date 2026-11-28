import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.titleStyle,
    required this.subtitleStyle,
  });

  final String title;
  final String subtitle;
  final TextStyle titleStyle;
  final TextStyle subtitleStyle;

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Column(
      spacing: isTablet ? AppSpacing.s10.unscaled : AppSpacing.s10,
      children: [
        Text(title, style: titleStyle, textAlign: TextAlign.center),
        Text(subtitle, style: subtitleStyle, textAlign: TextAlign.center),
      ],
    );
  }
}
