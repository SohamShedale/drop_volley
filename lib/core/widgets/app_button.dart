import 'package:material_ui/material_ui.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.onTap,
    required this.text,
    required this.backgroundColor,
    required this.textStyle,
    this.icon,
    this.iconAlignment = IconAlignment.start,
    this.padding,
    this.shape,
  });

  final VoidCallback onTap;
  final String text;
  final TextStyle textStyle;
  final Color backgroundColor;
  final Widget? icon;
  final IconAlignment iconAlignment;
  final EdgeInsetsGeometry? padding;
  final OutlinedBorder? shape;

  @override
  Widget build(BuildContext context) {
    final style = ElevatedButton.styleFrom(backgroundColor: backgroundColor, padding: padding, shape: shape);

    if (icon != null) {
      return ElevatedButton.icon(
        onPressed: onTap,
        style: style,
        icon: icon!,
        iconAlignment: iconAlignment,
        label: Text(text, style: textStyle),
      );
    }

    return ElevatedButton(
      onPressed: onTap,
      style: style,
      child: Text(text, style: textStyle),
    );
  }
}
