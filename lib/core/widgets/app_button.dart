import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.onTap,
    required this.text,
    required this.backgroundColor,
    required this.textStyle,
  });

  final VoidCallback onTap;
  final String text;
  final TextStyle textStyle;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(backgroundColor: backgroundColor),
      child: Text(text, style: textStyle),
    );
  }
}
