import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:drop_volley/core/widgets/not_found.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:drop_volley/features/following/presentation/widgets/tour_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class TournamentsGrid extends StatelessWidget {
  const TournamentsGrid({
    super.key,
    required this._scrollController,
    required this.tours,
    required this.tourImagePaths,
    required this.tourImageUrls,
    required this.isSearching,
  });

  final ScrollController _scrollController;
  final List<TournamentEntity> tours;
  final Map<String, String> tourImagePaths;
  final Map<String, String> tourImageUrls;
  final bool isSearching;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final followingBloc = context.read<FollowingBloc>();
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    if (tours.isEmpty) {
      return Expanded(
        child: NotFound(
          iconData: isSearching ? AppIcons.searchOff : AppIcons.errorOutline,
          title: isSearching ? locale.noResultsFound : locale.toursUnavailableTitle,
          message: isSearching ? locale.noTourFound : locale.toursUnavailableDesciption,
        ),
      );
    }

    return Expanded(
      child: GridView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isTablet ? 4 : 2,
          childAspectRatio: isTablet ? 0.82 : 0.82,
          crossAxisSpacing: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12,
          mainAxisSpacing: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12,
        ),
        itemCount: tours.length,
        itemBuilder: (context, index) {
          final tour = tours[index];
          final tourId = tour.tournamentKey;
          final imagePath = tourImagePaths[tourId.toString()];
          final imageUrl = tourImageUrls[tourId.toString()];
          final state = followingBloc.state as FetchedTours;
          final isFollowing = state.followedTourIds.contains(tourId);

          return RepaintBoundary(
            child: Container(
              padding: EdgeInsets.all(isTablet ? AppSpacing.s10.unscaled : AppSpacing.s12),
              decoration: BoxDecoration(
                color: colors.surfaceDefault,
                border: Border.all(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
                borderRadius: BorderRadius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg),
              ),
              child: Column(
                children: [
                  TourImage(tourId: tourId.toString(), imagePath: imagePath, imageUrl: imageUrl),
                  SizedBox(height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.s12),

                  Text(
                    tour.tournamentName,
                    style: AppFontStyle.bodyMedium.copyWith(
                      color: colors.contentPrimary,
                      fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),

                  Text(
                    tour.eventType,
                    style: AppFontStyle.captionMedium.copyWith(
                      color: colors.contentMuted,
                      fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                    ),
                  ),
                  SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),

                  if (tour.tournamentSurface.isNotEmpty)
                    Text(
                      '${locale.surface} - ${tour.tournamentSurface}',
                      style: AppFontStyle.captionMedium.copyWith(
                        color: colors.contentMuted,
                        fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                      ),
                    ),
                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    child: AppButton(
                      onTap: () {
                        if (isFollowing) {
                          followingBloc.add(UnfollowTourRequested(tourId: tourId));
                        } else {
                          followingBloc.add(FollowTourRequested(tourId: tourId));
                        }
                      },
                      text: isFollowing ? locale.following : locale.follow,
                      backgroundColor: isFollowing ? colors.surfaceElevated : colors.primary,
                      padding: isTablet ? EdgeInsets.symmetric(vertical: AppSpacing.sm.unscaled) : null,
                      textStyle: AppFontStyle.labelSmall.copyWith(
                        color: isFollowing ? colors.contentSecondary : colors.onPrimary,
                        fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
