import 'dart:async';

import 'package:drop_volley/app/router/navigation_shell_scope.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/failure_locale_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/core/utils/check_scrollbar_touch.dart';
import 'package:drop_volley/core/widgets/app_refresh_indicator.dart';
import 'package:drop_volley/features/rankings/presentation/bloc/rankings_bloc.dart';
import 'package:drop_volley/features/rankings/presentation/widgets/event_type_toggle.dart';
import 'package:drop_volley/features/rankings/presentation/widgets/no_rankings_widget.dart';
import 'package:drop_volley/features/rankings/presentation/widgets/rank_tile.dart';
import 'package:drop_volley/features/rankings/presentation/widgets/ranking_screen_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RankingsScreen extends StatefulWidget {
  const RankingsScreen({super.key});

  @override
  State<RankingsScreen> createState() => _RankingsScreenState();
}

class _RankingsScreenState extends State<RankingsScreen> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    final rankingsBloc = context.read<RankingsBloc>();
    if (rankingsBloc.state is! RankingsFetched) {
      rankingsBloc.add(FetchRankings(eventType: EventType.atp));
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh(BuildContext context) async {
    final rankingBloc = context.read<RankingsBloc>();
    final currentEventtype = rankingBloc.state.selectedEventType;

    final stateFuture = rankingBloc.stream.firstWhere(
      (state) => state is RankingsFetched || state is RankingsFetchError,
    );

    rankingBloc.add(FetchRankings(eventType: currentEventtype));
    await stateFuture.timeout(const Duration(seconds: 10), onTimeout: () => rankingBloc.state);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    return Scaffold(
      appBar: AppBar(
        title: Text(locale.rankings, style: AppFontStyle.bodyLarge.copyWith(color: colors.contentPrimary)),
      ),
      body: SafeArea(
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) return;
            NavigationShellScope.of(context).goBranch(0);
          },
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: BlocBuilder<RankingsBloc, RankingsState>(
                  buildWhen: (previous, current) => previous.selectedEventType != current.selectedEventType,
                  builder: (context, state) {
                    return EventTypeToggle(
                      value: state.selectedEventType,
                      onChanged: (newType) {
                        if (newType != state.selectedEventType) {
                          context.read<RankingsBloc>().add(FetchRankings(eventType: newType));
                        }
                      },
                    );
                  },
                ),
              ),
              Expanded(
                child: AppRefreshIndicator(
                  onRefresh: () => _handleRefresh(context),
                  child: BlocConsumer<RankingsBloc, RankingsState>(
                    listener: (context, state) {
                      if (state is RankingsFetchError) {
                        unawaited(getIt<SnackbarService>().showError(context, state.failure.localized(locale)));
                      }
                    },
                    builder: (context, state) {
                      if (state is RankingsLoading) {
                        return const RankingScreenShimmer();
                      }

                      if (state is RankingsFetched) {
                        final rankings = state.rankings;

                        if (rankings.isEmpty) {
                          return NoRankingsWidget();
                        }

                        return Listener(
                          onPointerDown: (event) => checkScrollbarTouch(event, context),
                          behavior: HitTestBehavior.translucent,
                          child: Scrollbar(
                            controller: _scrollController,
                            interactive: true,
                            thumbVisibility: true,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                              child: ListView.builder(
                                controller: _scrollController,
                                itemExtent: AppSpacing.s72,
                                physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                                itemCount: rankings.length,
                                itemBuilder: (context, index) {
                                  final rank = rankings[index];
                                  return RankTile(rank: rank);
                                },
                              ),
                            ),
                          ),
                        );
                      }

                      return const NoRankingsWidget();
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
