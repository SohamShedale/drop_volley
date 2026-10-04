import 'dart:async';

import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/widgets/app_refresh_indicator.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/presentation/bloc/fixtures/fixtures_bloc.dart';
import 'package:drop_volley/features/matches/presentation/cubit/live_cubit.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_accordion.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_accordion_shimmer.dart';
import 'package:drop_volley/features/matches/presentation/widgets/no_fixtures_widget.dart';
import 'package:drop_volley/features/matches/presentation/widgets/unable_to_load.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DateFixturesPage extends StatefulWidget {
  const DateFixturesPage({super.key, required this.date, required this.onRefresh});

  final DateTime date;
  final Future<void> Function() onRefresh;

  @override
  State<DateFixturesPage> createState() => _DateFixturesPageState();
}

class _DateFixturesPageState extends State<DateFixturesPage> {
  late final ScrollController _scrollController;
  static final double _scrollbarHitWidth = AppSpacing.s28;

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

  void _checkScrollbarTouch(PointerDownEvent event, BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    if (event.position.dx >= screenWidth - _scrollbarHitWidth) {
      unawaited(HapticFeedback.vibrate());
    }
  }

  @override
  Widget build(BuildContext context) {
    final normalizedDate = widget.date.dateOnly;

    return AppRefreshIndicator(
      onRefresh: widget.onRefresh,
      child: BlocBuilder<FixturesBloc, FixturesState>(
        builder: (context, state) {
          final date = normalizedDate.toIso8601String();

          return BlocBuilder<LiveCubit, LiveState>(
            builder: (context, liveState) {
              return Listener(
                onPointerDown: (event) => _checkScrollbarTouch(event, context),
                behavior: HitTestBehavior.translucent,
                child: Scrollbar(
                  controller: _scrollController,
                  interactive: true,
                  thumbVisibility: true,
                  child: CustomScrollView(
                    key: WidgetKeys.fixturesDate(date),
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                    slivers: [
                      SliverPadding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20, vertical: AppSpacing.lg),
                        sliver: _buildSliverContent(
                          context: context,
                          state: state,
                          targetDate: normalizedDate,
                          isLiveEnabled: liveState.isLive,
                        ),
                      ),
                    ],
                  ),
                ),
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
  }) {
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
        separatorBuilder: (_, _) => SizedBox(height: AppSpacing.xl),
        itemBuilder: (_, _) => const MatchAccordionShimmer(),
      );
    }

    if (state is FixturesFetched) {
      final dateMatches = state.fixturesByDate[targetDate];

      if (dateMatches == null) {
        return SliverList.separated(
          itemCount: 4,
          separatorBuilder: (_, _) => SizedBox(height: AppSpacing.xl),
          itemBuilder: (_, _) => const MatchAccordionShimmer(),
        );
      }

      final tournaments = filterMatches(dateMatches);

      if (tournaments.isEmpty) {
        return const SliverFillRemaining(hasScrollBody: false, child: Center(child: NoFixturesWidget()));
      }

      return SliverList.separated(
        itemCount: tournaments.length,
        separatorBuilder: (_, _) => SizedBox(height: AppSpacing.xl),
        itemBuilder: (context, index) {
          return MatchAccordion(matchByTournament: tournaments[index], initiallyExpanded: true);
        },
      );
    }

    if (state is FixturesFetchedError && state.failedDate == targetDate) {
      return const SliverFillRemaining(hasScrollBody: false, child: Center(child: UnableToLoad()));
    }

    return SliverList.separated(
      itemCount: 4,
      separatorBuilder: (_, _) => SizedBox(height: AppSpacing.xl),
      itemBuilder: (_, _) => const MatchAccordionShimmer(),
    );
  }
}
