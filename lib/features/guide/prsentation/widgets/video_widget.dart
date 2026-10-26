import 'package:cached_network_image/cached_network_image.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VideoWidget extends StatelessWidget {
  const VideoWidget({super.key, required this.thumbnailUrl, required this.onTap});

  final String thumbnailUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: SizedBox(
          width: double.infinity,
          height: 200.w,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: CachedNetworkImage(
                  imageUrl: thumbnailUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Center(child: CircularProgressIndicator(color: colors.primary)),
                  errorWidget: (context, url, error) => Center(
                    child: Icon(AppIcons.emptyVideo, size: AppSpacing.s40, color: colors.contentMuted),
                  ),
                ),
              ),

              Positioned.fill(child: ColoredBox(color: Colors.black26)),

              Container(
                width: AppSpacing.s56,
                height: AppSpacing.s40,
                decoration: BoxDecoration(shape: BoxShape.circle, color: colors.primary),
                child: Icon(AppIcons.playIcon, color: colors.onPrimary, size: AppSpacing.xl),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
