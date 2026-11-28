import 'package:cached_network_image/cached_network_image.dart';
import 'package:drop_volley/app/theme/app_colors.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class TourImage extends StatefulWidget {
  const TourImage({super.key, required this.tourId, required this.imagePath, required this.imageUrl});

  final String tourId;
  final String? imagePath;
  final String? imageUrl;

  @override
  State<TourImage> createState() => _TourImageState();
}

class _TourImageState extends State<TourImage> {
  bool _requested = false;

  @override
  void initState() {
    super.initState();
    _requestImage();
  }

  @override
  void didUpdateWidget(covariant TourImage oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.tourId != widget.tourId) {
      _requested = false;
      _requestImage();
    }
  }

  void _requestImage() {
    if (_requested) {
      return;
    }

    if (widget.imageUrl != null) {
      return;
    }

    if (widget.imagePath == null || widget.imagePath!.isEmpty) {
      return;
    }

    _requested = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      context.read<FollowingBloc>().add(LoadTourImage(tourId: widget.tourId));
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    Widget child;

    if (widget.imageUrl != null) {
      child = CachedNetworkImage(
        imageUrl: widget.imageUrl!,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        placeholder: (_, _) => _loading(colors),
        errorWidget: (_, _, _) => _placeholder(colors, isTablet),
      );
    } else if (widget.imagePath != null && widget.imagePath!.isNotEmpty) {
      child = _loading(colors);
    } else {
      child = _placeholder(colors, isTablet);
    }

    return Container(
      padding: EdgeInsets.all(isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
      width: isTablet ? AppSpacing.xxl.unscaled : AppSpacing.xxl,
      height: isTablet ? AppSpacing.xxl.unscaled : AppSpacing.xxl,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }

  Widget _placeholder(AppColors colors, bool isTablet) {
    return Icon(AppIcons.image, color: colors.contentMuted, size: isTablet ? AppSpacing.lg.unscaled : null);
  }

  Widget _loading(AppColors colors) {
    return Center(
      child: SizedBox(
        width: AppSpacing.md,
        height: AppSpacing.md,
        child: CircularProgressIndicator(strokeWidth: AppSpacing.xxs.unscaled, color: colors.primary),
      ),
    );
  }
}
