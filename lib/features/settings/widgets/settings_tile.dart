import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';

class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.value,
    required this.onTap,
    this.listTileContentColor,
  });

  final IconData icon;
  final String title;
  final String? value;
  final VoidCallback onTap;
  final Color? listTileContentColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: listTileContentColor ?? colors.contentMuted),
      title: Text(
        title,
        style: AppFontStyle.bodyRegular.copyWith(color: listTileContentColor ?? colors.contentPrimary),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null) ...[Text(value!, style: AppFontStyle.bodySmall.copyWith(color: colors.contentMuted))],
          Icon(AppIcons.chevronRightRounded, color: listTileContentColor ?? colors.contentMuted),
        ],
      ),
    );
  }
}
