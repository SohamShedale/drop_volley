import 'dart:async';

import 'package:drop_volley/app/router/navigation_shell_scope.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/failure_locale_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/core/utils/check_scrollbar_touch.dart';
import 'package:drop_volley/core/widgets/app_refresh_indicator.dart';
import 'package:drop_volley/core/widgets/app_search_field.dart';
import 'package:drop_volley/core/widgets/app_toggle_tabs.dart';
import 'package:drop_volley/core/widgets/not_found.dart';
import 'package:drop_volley/features/rankings/presentation/bloc/rankings_bloc.dart';
import 'package:drop_volley/features/rankings/presentation/widgets/rank_tile.dart';
import 'package:drop_volley/features/rankings/presentation/widgets/ranking_screen_shimmer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class RankingsScreen extends StatefulWidget {
  const RankingsScreen({super.key});

  @override
  State<RankingsScreen> createState() => _RankingsScreenState();
}

class _RankingsScreenState extends State<RankingsScreen> {
  late final ScrollController _scrollController;
  late final TextEditingController _textEditingController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _textEditingController = TextEditingController();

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
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          locale.rankings,
          style: AppFontStyle.bodyLarge.copyWith(
            color: colors.contentPrimary,
            fontSize: isTablet ? AppSpacing.s18.unscaled : null,
          ),
        ),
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
                padding: EdgeInsets.symmetric(
                  vertical: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
                  horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg,
                ),
                child: Column(
                  spacing: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                  children: [
                    AppSearchField(
                      controller: _textEditingController,
                      label: locale.searchPlayers,
                      onChanged: (value) {
                        context.read<RankingsBloc>().add(SearchPlayer(query: value));
                      },
                    ),
                    BlocBuilder<RankingsBloc, RankingsState>(
                      buildWhen: (previous, current) => previous.selectedEventType != current.selectedEventType,
                      builder: (context, state) {
                        return AppToggleTabs(
                          items: EventType.values,
                          value: state.selectedEventType,
                          labelBuilder: (type) => type.name.toUpperCase(),
                          onChanged: (newType) {
                            if (newType != state.selectedEventType) {
                              context.read<RankingsBloc>().add(FetchRankings(eventType: newType));
                            }
                          },
                        );
                      },
                    ),
                  ],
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
                      return switch (state) {
                        RankingsInitial() || RankingsLoading() => const RankingScreenShimmer(),

                        RankingsFetched(:final rankings, searchQuery: final query)
                            when rankings.isEmpty && query != null && query.isNotEmpty =>
                          NotFound(
                            iconData: AppIcons.searchOff,
                            title: locale.noResultsFound,
                            message: locale.noPlayerFound,
                          ),

                        RankingsFetched(:final rankings) when rankings.isEmpty => NotFound(
                          iconData: AppIcons.leaderBoardOutline,
                          title: locale.couldNotLoadRankingsTitle,
                          message: locale.couldNotLoadRankingsMessage,
                        ),

                        RankingsFetched(:final rankings) => Listener(
                          onPointerDown: (event) => checkScrollbarTouch(event, context),
                          behavior: HitTestBehavior.translucent,
                          child: Scrollbar(
                            controller: _scrollController,
                            interactive: true,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg,
                              ),
                              child: ListView.builder(
                                controller: _scrollController,
                                itemExtent: isTablet ? AppSpacing.s72.unscaled : AppSpacing.s72,
                                physics: const AlwaysScrollableScrollPhysics(parent: ClampingScrollPhysics()),
                                itemCount: rankings.length,
                                itemBuilder: (context, index) {
                                  final rank = rankings[index];
                                  return RankTile(rank: rank);
                                },
                              ),
                            ),
                          ),
                        ),

                        RankingsFetchError() => NotFound(
                          iconData: AppIcons.leaderBoardOutline,
                          title: locale.couldNotLoadRankingsTitle,
                          message: locale.couldNotLoadRankingsMessage,
                        ),

                        _ => const SizedBox.shrink(),
                      };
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
