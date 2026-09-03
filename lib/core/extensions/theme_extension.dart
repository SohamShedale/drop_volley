import 'package:drop_volley/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

extension ThemeExtension on BuildContext {
  AppColors get color => Theme.of(this).extension<AppColors>()!;
}
