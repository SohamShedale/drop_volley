import 'dart:async';

import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/capitalize_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:drop_volley/core/widgets/dynamic_country_flag.dart';
import 'package:drop_volley/core/widgets/not_found.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:drop_volley/features/player-profile/presentation/bottom_sheets/player_profile_sheet_helper.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PlayersGrid extends StatelessWidget {
  const PlayersGrid({super.key, required this._scrollController, required this.players, required this.isSearching});

  final ScrollController _scrollController;
  final List<RankingsEntity> players;
  final bool isSearching;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final followingBloc = context.read<FollowingBloc>();

    // TODO: Fix this logic to show only when search result not found
    if (players.isEmpty) {
      return Expanded(
        child: NotFound(
          iconData: isSearching ? AppIcons.searchOff : AppIcons.errorOutline,
          title: isSearching ? locale.noResultsFound : locale.playersUnavailableTitle,
          message: isSearching ? locale.noPlayerFound : locale.playersUnavailableDesciption,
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
        itemCount: players.length,
        itemBuilder: (context, index) {
          final player = players[index];
          final playerId = player.playerId;
          final state = followingBloc.state as FetchedPlayers;
          final isFollowing = state.followedPlayerIds.contains(playerId);

          return RepaintBoundary(
            child: GestureDetector(
              onTap: () {
                unawaited(PlayerProfileSheet.show(context: context, playerId: player.playerId));
              },
              child: Container(
                padding: EdgeInsets.all(AppSpacing.s12),
                decoration: BoxDecoration(
                  color: colors.surfaceDefault,
                  border: Border.all(color: colors.borderSubtle, width: 2),
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                ),
                child: Column(
                  children: [
                    Container(
                      width: AppSpacing.xxl,
                      height: AppSpacing.xxl,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.surfaceElevated,
                        border: Border.all(color: colors.borderSubtle, width: 1.5),
                      ),
                      child: Text(player.playerName.initials()),
                    ),

                    SizedBox(height: AppSpacing.xs),

                    SizedBox(
                      height: AppSpacing.s40,
                      child: Center(
                        child: Text(
                          player.playerName,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
                        ),
                      ),
                    ),

                    // Text(player.league, style: AppFontStyle.captionSmall.copyWith(color: colors.contentSecondary)),
                    SizedBox(height: AppSpacing.xs),

                    if (!player.country.toLowerCase().contains('world'))
                      Row(
                        spacing: AppSpacing.sm,
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DynamicCountryFlag(countryName: player.country),
                          Flexible(
                            child: Text(
                              player.country,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppFontStyle.captionMedium.copyWith(color: colors.contentSecondary),
                            ),
                          ),
                        ],
                      ),

                    const Spacer(),

                    SizedBox(
                      width: double.infinity,
                      child: AppButton(
                        onTap: () {
                          if (isFollowing) {
                            followingBloc.add(UnfollowPlayerRequested(playerId: playerId));
                          } else {
                            followingBloc.add(FollowPlayerRequested(playerId: playerId));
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
            ),
          );
        },
      ),
    );
  }
}
