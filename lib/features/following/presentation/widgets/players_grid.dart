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
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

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
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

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
          crossAxisCount: isTablet ? 4 : 2,
          childAspectRatio: isTablet ? 0.82 : 0.82,
          crossAxisSpacing: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12,
          mainAxisSpacing: isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12,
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
                padding: EdgeInsets.all(isTablet ? AppSpacing.s10.unscaled : AppSpacing.s12),
                decoration: BoxDecoration(
                  color: colors.surfaceDefault,
                  border: Border.all(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
                  borderRadius: BorderRadius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg),
                ),
                child: Column(
                  children: [
                    Container(
                      width: isTablet ? AppSpacing.xxl.unscaled : AppSpacing.xxl,
                      height: isTablet ? AppSpacing.xxl.unscaled : AppSpacing.xxl,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.surfaceElevated,
                        border: Border.all(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
                      ),
                      child: Text(
                        player.playerName.initials(),
                        style: TextStyle(fontSize: isTablet ? AppSpacing.s14.unscaled : null),
                      ),
                    ),

                    SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),

                    SizedBox(
                      height: isTablet ? AppSpacing.s40.unscaled : AppSpacing.s40,
                      child: Center(
                        child: Text(
                          player.playerName,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppFontStyle.bodyMedium.copyWith(
                            color: colors.contentPrimary,
                            fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),

                    if (!player.country.toLowerCase().contains('world'))
                      Row(
                        spacing: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DynamicCountryFlag(countryName: player.country),
                          Flexible(
                            child: Text(
                              player.country,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppFontStyle.captionMedium.copyWith(
                                color: colors.contentSecondary,
                                fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                              ),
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
            ),
          );
        },
      ),
    );
  }
}
