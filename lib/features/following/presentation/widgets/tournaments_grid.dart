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
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

    // TODO: Fix this logic to show only when search result not found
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
          crossAxisCount: 2,
          childAspectRatio: 0.82,
          crossAxisSpacing: AppSpacing.s12,
          mainAxisSpacing: AppSpacing.s12,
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
              padding: EdgeInsets.all(AppSpacing.s12),
              decoration: BoxDecoration(
                color: colors.surfaceDefault,
                border: Border.all(color: colors.borderSubtle, width: 2),
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              child: Column(
                children: [
                  TourImage(tourId: tourId.toString(), imagePath: imagePath, imageUrl: imageUrl),
                  SizedBox(height: AppSpacing.s12),

                  Text(
                    tour.tournamentName,
                    style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: AppSpacing.xs),

                  Text(tour.eventType, style: AppFontStyle.captionMedium.copyWith(color: colors.contentMuted)),
                  SizedBox(height: AppSpacing.xs),

                  if (tour.tournamentSurface.isNotEmpty)
                    Text(
                      '${locale.surface} - ${tour.tournamentSurface}',
                      style: AppFontStyle.captionMedium.copyWith(color: colors.contentMuted),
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
                      textStyle: AppFontStyle.labelSmall.copyWith(
                        color: isFollowing ? colors.contentSecondary : colors.onPrimary,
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
