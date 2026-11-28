import 'dart:async';

import 'package:drop_volley/app/router/app_path_parameters.dart';
import 'package:drop_volley/app/router/route_names.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/utils/check_scrollbar_touch.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:drop_volley/core/widgets/app_refresh_indicator.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/presentation/bloc/fixtures/fixtures_bloc.dart';
import 'package:drop_volley/features/matches/presentation/cubit/live_cubit.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_accordion.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_accordion_shimmer.dart';
import 'package:drop_volley/features/matches/presentation/widgets/no_fixtures_widget.dart';
import 'package:drop_volley/features/matches/presentation/widgets/unable_to_load.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class DateFixturesPage extends StatefulWidget {
  const DateFixturesPage({super.key, required this.date, required this.onRefresh});

  final DateTime date;
  final Future<void> Function() onRefresh;

  @override
  State<DateFixturesPage> createState() => _DateFixturesPageState();
}

class _DateFixturesPageState extends State<DateFixturesPage> {
  late final ScrollController _scrollController;
  bool _isOtherMatchesExpanded = true;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _openMatchDetails({
    required BuildContext context,
    required MatchEntity match,
    required List<MatchByTournamentEntity> tournaments,
  }) {
    MatchByTournamentEntity? matchingTournament;

    for (final tournament in tournaments) {
      if (tournament.tournamentId == match.tournamentId) {
        matchingTournament = tournament;
        break;
      }
    }

    // Never navigate with incorrect tournament metadata.
    if (matchingTournament == null) return;

    context.goNamed(
      RouteNames.matchDetails,
      pathParameters: {AppPathParameters.tournamentName: matchingTournament.tournamentName},
      queryParameters: {AppPathParameters.tournamentType: matchingTournament.tournamentType},
      extra: match,
    );
  }

  @override
  Widget build(BuildContext context) {
    final normalizedDate = widget.date.dateOnly;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return AppRefreshIndicator(
      onRefresh: widget.onRefresh,
      child: BlocBuilder<FixturesBloc, FixturesState>(
        builder: (context, state) {
          final date = normalizedDate.toIso8601String();

          return BlocBuilder<LiveCubit, LiveState>(
            builder: (context, liveState) {
              return BlocBuilder<FollowingBloc, FollowingState>(
                builder: (context, followingState) {
                  return Listener(
                    onPointerDown: (event) => checkScrollbarTouch(event, context),
                    behavior: HitTestBehavior.translucent,
                    child: Scrollbar(
                      controller: _scrollController,
                      interactive: true,
                      child: CustomScrollView(
                        key: WidgetKeys.fixturesDate(date),
                        controller: _scrollController,
                        physics: const AlwaysScrollableScrollPhysics(parent: ClampingScrollPhysics()),
                        slivers: [
                          SliverPadding(
                            padding: EdgeInsets.symmetric(
                              horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.s20,
                              vertical: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg,
                            ),
                            sliver: _buildSliverContent(
                              context: context,
                              state: state,
                              targetDate: normalizedDate,
                              isLiveEnabled: liveState.isLive,
                              followingState: followingState,
                              isTablet: isTablet,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildSliverContent({
    required BuildContext context,
    required FixturesState state,
    required DateTime targetDate,
    required bool isLiveEnabled,
    required FollowingState followingState,
    required bool isTablet,
  }) {
    final colors = context.colors;
    final locale = context.locale;
    final gap = isTablet ? AppSpacing.md.unscaled : AppSpacing.xl;

    List<MatchByTournamentEntity> filterMatches(List<MatchByTournamentEntity> tournaments) {
      if (!isLiveEnabled) return tournaments;

      return tournaments
          .map((tournament) {
            final liveMatches = tournament.matches.where((m) => m.isLive).toList();
            if (liveMatches.isEmpty) return null;

            return MatchByTournamentEntity(
              tournamentId: tournament.tournamentId,
              tournamentName: tournament.tournamentName,
              tournamentType: tournament.tournamentType,
              matches: liveMatches,
            );
          })
          .whereType<MatchByTournamentEntity>()
          .toList();
    }

    if (state is FixturesLoading && state.loadingDate == targetDate) {
      return SliverList.separated(
        itemCount: 4,
        separatorBuilder: (_, _) => SizedBox(height: gap),
        itemBuilder: (_, _) => const MatchAccordionShimmer(),
      );
    }

    if (state is FixturesFetched) {
      final dateMatches = state.fixturesByDate[targetDate];

      if (dateMatches == null) {
        return SliverList.separated(
          itemCount: 4,
          separatorBuilder: (_, _) => SizedBox(height: gap),
          itemBuilder: (_, _) => const MatchAccordionShimmer(),
        );
      }

      // Preserve your existing Live-mode behaviour.
      final tournaments = filterMatches(dateMatches);

      if (tournaments.isEmpty) {
        return const SliverFillRemaining(hasScrollBody: false, child: Center(child: NoFixturesWidget()));
      }

      // Preferences aren't ready yet. Show the existing fixture layout
      // until we know which players and tournaments the user follows.
      if (!followingState.preferencesLoaded) {
        return SliverList.separated(
          itemCount: tournaments.length,
          separatorBuilder: (_, _) => SizedBox(height: gap),
          itemBuilder: (context, index) {
            return MatchAccordion(matchByTournament: tournaments[index], initiallyExpanded: true);
          },
        );
      }

      final filtered = _filterFixtures(
        tournaments: tournaments,
        followedPlayerIds: followingState.followedPlayerIds,
        followedTourIds: followingState.followedTourIds,
      );

      final accordionWidgets = <Widget>[];

      // Section 1: one combined accordion for all followed-player matches.
      if (filtered.followedPlayerMatches.isNotEmpty) {
        final allFollowedPlayerMatches = filtered.followedPlayerMatches
            .expand((tournament) => tournament.matches)
            .toList();

        final followingAccordionData = MatchByTournamentEntity(
          tournamentId: -1,
          tournamentName: locale.following,
          tournamentType: '',
          matches: allFollowedPlayerMatches,
        );

        accordionWidgets.add(
          MatchAccordion(
            matchByTournament: followingAccordionData,
            initiallyExpanded: true,
            titleOverride: locale.following,
            showTournamentType: false,
            onMatchTap: (match) {
              _openMatchDetails(context: context, match: match, tournaments: tournaments);
            },
          ),
        );
      }

      // Section 2: each followed tournament displays all its matches.
      if (filtered.followedTournamentMatches.isNotEmpty) {
        for (final tournament in filtered.followedTournamentMatches) {
          accordionWidgets.add(MatchAccordion(matchByTournament: tournament, initiallyExpanded: true));
        }
      }

      if (filtered.followedPlayerMatches.isEmpty && filtered.followedTournamentMatches.isEmpty) {
        accordionWidgets.add(
          Column(
            spacing: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
            children: [
              Text(
                locale.following,
                style: AppFontStyle.bodyLargeBold.copyWith(
                  color: colors.contentPrimary,
                  fontSize: isTablet ? AppSpacing.md.unscaled : null,
                ),
              ),
              Text(
                locale.noMatchesTitle,
                style: AppFontStyle.bodyMedium.copyWith(
                  color: colors.contentPrimary,
                  fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                ),
              ),
            ],
          ),
        );
      }

      // Section 3: matches not displayed in either followed section.
      if (filtered.otherMatches.isNotEmpty) {
        accordionWidgets.add(
          Center(
            child: AppButton(
              onTap: () {
                // TODO: Replace with Cubit if needed
                setState(() {
                  _isOtherMatchesExpanded = !_isOtherMatchesExpanded;
                });
              },
              text: _isOtherMatchesExpanded ? locale.hideAll : locale.showAll,
              backgroundColor: colors.surfaceDefault,
              padding: isTablet
                  ? EdgeInsets.symmetric(horizontal: AppSpacing.md.unscaled, vertical: AppSpacing.sm.unscaled)
                  : null,
              icon: AnimatedRotation(
                turns: _isOtherMatchesExpanded ? 0.5 : 0,
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  AppIcons.chevronUpRounded,
                  color: colors.contentSecondary,
                  size: isTablet ? AppSpacing.s18.unscaled : null,
                ),
              ),
              textStyle: AppFontStyle.bodyMedium.copyWith(
                color: colors.contentSecondary,
                fontWeight: FontWeight.bold,
                fontSize: isTablet ? AppSpacing.s14.unscaled : null,
              ),
            ),
          ),
        );

        // Add fixtures only when the section is expanded.
        if (_isOtherMatchesExpanded) {
          for (final tournament in filtered.otherMatches) {
            accordionWidgets.add(MatchAccordion(matchByTournament: tournament, initiallyExpanded: true));
          }
        }
      }

      if (accordionWidgets.isEmpty) {
        return const SliverFillRemaining(hasScrollBody: false, child: Center(child: NoFixturesWidget()));
      }

      return SliverList.separated(
        itemCount: accordionWidgets.length,
        separatorBuilder: (_, _) => SizedBox(height: gap),
        itemBuilder: (context, index) => accordionWidgets[index],
      );
    }

    if (state is FixturesFetchedError && state.failedDate == targetDate) {
      return const SliverFillRemaining(hasScrollBody: false, child: Center(child: UnableToLoad()));
    }

    return SliverList.separated(
      itemCount: 4,
      separatorBuilder: (_, _) => SizedBox(height: gap),
      itemBuilder: (_, _) => const MatchAccordionShimmer(),
    );
  }
}

class _FilteredFixtures {
  const _FilteredFixtures({
    required this.followedPlayerMatches,
    required this.followedTournamentMatches,
    required this.otherMatches,
  });

  final List<MatchByTournamentEntity> followedPlayerMatches;
  final List<MatchByTournamentEntity> followedTournamentMatches;
  final List<MatchByTournamentEntity> otherMatches;
}

_FilteredFixtures _filterFixtures({
  required List<MatchByTournamentEntity> tournaments,
  required Set<int> followedPlayerIds,
  required Set<int> followedTourIds,
}) {
  final followedPlayerMatches = <MatchByTournamentEntity>[];
  final followedTournamentMatches = <MatchByTournamentEntity>[];
  final otherMatches = <MatchByTournamentEntity>[];

  for (final tournament in tournaments) {
    // Section 1: matches involving at least one followed player.
    final playerMatches = tournament.matches.where((match) {
      return followedPlayerIds.contains(match.playerA.playerId) || followedPlayerIds.contains(match.playerB.playerId);
    }).toList();

    if (playerMatches.isNotEmpty) {
      followedPlayerMatches.add(
        MatchByTournamentEntity(
          tournamentId: tournament.tournamentId,
          tournamentName: tournament.tournamentName,
          tournamentType: tournament.tournamentType,
          matches: playerMatches,
        ),
      );
    }

    // Section 2: every match in a followed tournament.
    final isFollowedTournament = followedTourIds.contains(tournament.tournamentId);

    if (isFollowedTournament) {
      followedTournamentMatches.add(tournament);
    }

    // Section 3: matches not shown in either followed section.
    final remainingMatches = tournament.matches.where((match) {
      final isFollowedPlayer =
          followedPlayerIds.contains(match.playerA.playerId) || followedPlayerIds.contains(match.playerB.playerId);

      return !isFollowedPlayer && !isFollowedTournament;
    }).toList();

    if (remainingMatches.isNotEmpty) {
      otherMatches.add(
        MatchByTournamentEntity(
          tournamentId: tournament.tournamentId,
          tournamentName: tournament.tournamentName,
          tournamentType: tournament.tournamentType,
          matches: remainingMatches,
        ),
      );
    }
  }

  return _FilteredFixtures(
    followedPlayerMatches: followedPlayerMatches,
    followedTournamentMatches: followedTournamentMatches,
    otherMatches: otherMatches,
  );
}
