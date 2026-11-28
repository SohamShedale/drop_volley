import 'package:cached_network_image/cached_network_image.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class VideoWidget extends StatelessWidget {
  const VideoWidget({super.key, required this.thumbnailUrl, required this.onTap});

  final String thumbnailUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
        child: SizedBox(
          width: double.infinity,
          height: isTablet ? AppSpacing.s200.unscaled : AppSpacing.s200,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: CachedNetworkImage(
                  imageUrl: thumbnailUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Center(child: CircularProgressIndicator(color: colors.primary)),
                  errorWidget: (context, url, error) {
                    if (url.contains('maxresdefault.jpg')) {
                      return CachedNetworkImage(
                        imageUrl: url.replaceAll('maxresdefault.jpg', 'hqdefault.jpg'),
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Center(child: CircularProgressIndicator(color: colors.primary)),
                        errorWidget: (context, url, error) => Center(
                          child: Icon(
                            AppIcons.emptyVideo,
                            size: isTablet ? AppSpacing.s36.unscaled : AppSpacing.s40,
                            color: colors.contentMuted,
                          ),
                        ),
                      );
                    }
                    return Center(
                      child: Icon(
                        AppIcons.emptyVideo,
                        size: isTablet ? AppSpacing.s36.unscaled : AppSpacing.s40,
                        color: colors.contentMuted,
                      ),
                    );
                  },
                ),
              ),

              Positioned.fill(child: ColoredBox(color: Colors.black26)),

              Container(
                width: isTablet ? AppSpacing.s56.unscaled : AppSpacing.s56,
                height: isTablet ? AppSpacing.s40.unscaled : AppSpacing.s40,
                decoration: BoxDecoration(shape: BoxShape.circle, color: colors.primary),
                child: Icon(
                  AppIcons.playIcon,
                  color: colors.onPrimary,
                  size: isTablet ? AppSpacing.xl.unscaled : AppSpacing.xl,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
