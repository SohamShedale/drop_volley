import 'dart:async';

import 'package:drop_volley/core/design_system/app_font_size.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/extensions/failure_locale_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:drop_volley/core/widgets/app_refresh_indicator.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/presentation/bloc/date_filter/date_selection_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/fixtures/fixtures_bloc.dart';
import 'package:drop_volley/features/matches/presentation/cubit/live_cubit.dart';
import 'package:drop_volley/features/matches/presentation/widgets/horizontal_date_list.dart';
import 'package:drop_volley/features/matches/presentation/widgets/live_indicator.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_accordion.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_accordion_shimmer.dart';
import 'package:drop_volley/features/matches/presentation/widgets/no_fixtures_widget.dart';
import 'package:drop_volley/features/matches/presentation/widgets/unable_to_load.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final bloc = context.read<FixturesBloc>();

    switch (state) {
      case AppLifecycleState.resumed:
        bloc.add(const ResumeLiveUpdates());
        break;

      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        bloc.add(const PauseLiveUpdates());
        break;

      case AppLifecycleState.inactive:
        break;
    }

    super.didChangeAppLifecycleState(state);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _openCalendarPicker(BuildContext context) async {
    final bloc = context.read<DateSelectionBloc>();
    final initialDate = bloc.state.selectedDate;

    // TODO: change claendar view, seprate function from widget
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      // TODO: change this years
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      bloc.add(CustomDatePicked(picked));
    }
  }

  Future<void> _handleRefresh(BuildContext context) async {
    final date = context.read<DateSelectionBloc>().state.selectedDate;
    final fixtureBloc = context.read<FixturesBloc>();

    final stateFuture = fixtureBloc.stream.firstWhere(
      (state) => state is FixturesFetched || state is FixturesFetchedError,
    );

    fixtureBloc.add(FetchFixtures(dateTime: date));

    await stateFuture.timeout(const Duration(seconds: 10), onTimeout: () => fixtureBloc.state);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    final iconButtonStyle = IconButton.styleFrom(
      backgroundColor: colors.surfaceDefault,
      foregroundColor: colors.contentPrimary,
      shape: const CircleBorder(),
    );

    return MultiBlocListener(
      listeners: [
        BlocListener<DateSelectionBloc, DateSelectionState>(
          listenWhen: (previous, current) => previous.selectedDate != current.selectedDate,
          listener: (context, state) {
            context.read<FixturesBloc>().add(FetchFixtures(dateTime: state.selectedDate));
          },
        ),
        BlocListener<FixturesBloc, FixturesState>(
          listener: (context, state) {
            final appsnackBar = getIt<SnackbarService>();

            if (state is FixturesFetchedError) {
              unawaited(appsnackBar.showError(context, state.failure.localized(locale)));
            }
          },
          child: Container(),
        ),
      ],
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(kToolbarHeight),
          child: Padding(
            padding: EdgeInsets.only(left: AppSpacing.lg, right: AppSpacing.s12),
            child: AppBar(
              centerTitle: false,
              automaticallyImplyLeading: false,
              titleSpacing: 0,
              title: Row(
                spacing: AppSpacing.s12,
                children: [
                  Text(
                    'DropVolley',
                    style: AppFontStyle.barndLogo.copyWith(
                      color: colors.contentPrimary,
                      fontWeight: FontWeight.w400,
                      fontSize: AppFontSize.xxl,
                    ),
                  ),
                  const LiveIndicator(),
                ],
              ),
              actions: [
                IconButton(onPressed: () {}, icon: Icon(AppIcons.searchOutline), style: iconButtonStyle),
                IconButton(
                  onPressed: () => _openCalendarPicker(context),
                  icon: Icon(AppIcons.calendarMonthOutline),
                  style: iconButtonStyle,
                ),
              ],
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              const Padding(padding: EdgeInsets.symmetric(vertical: 8.0), child: HorizontalDateList()),
              const Divider(height: 1),

              Expanded(
                child: AppRefreshIndicator(
                  onRefresh: () => _handleRefresh(context),
                  child: BlocBuilder<FixturesBloc, FixturesState>(
                    builder: (context, state) {
                      return BlocBuilder<LiveCubit, LiveState>(
                        builder: (context, liveState) {
                          return CustomScrollView(
                            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                            slivers: [
                              SliverPadding(
                                padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20, vertical: AppSpacing.lg),
                                sliver: _buildSliverContent(context, state, liveState.isLive),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: BlocBuilder<DateSelectionBloc, DateSelectionState>(
          builder: (context, state) {
            final isToday = state.selectedDate == DateTime.now().dateOnly;

            if (isToday) return const SizedBox.shrink();

            return Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.xxxl),
              child: AppButton(
                backgroundColor: colors.primary,
                textStyle: AppFontStyle.labelMedium.copyWith(color: colors.onPrimary),
                onTap: () => context.read<DateSelectionBloc>().add(TodayPressed()),
                text: locale.today,
              ),
            );
          },
        ),
      ),
    );
  }
}

Widget _buildSliverContent(BuildContext context, FixturesState state, bool isLiveEnabled) {
  List<MatchByTournamentEntity> getList(FixturesFetched state) {
    return isLiveEnabled
        ? state.matches
              .map((tournament) {
                final liveMatches = tournament.matches.where((match) => match.isLive).toList();
                if (liveMatches.isEmpty) return null;

                return MatchByTournamentEntity(
                  tournamentId: tournament.tournamentId,
                  tournamentName: tournament.tournamentName,
                  tournamentType: tournament.tournamentType,
                  matches: liveMatches,
                );
              })
              .whereType<MatchByTournamentEntity>()
              .toList()
        : state.matches;
  }

  if (state is FixturesLoading) {
    return SliverList.separated(
      itemCount: 4,
      separatorBuilder: (_, _) => SizedBox(height: AppSpacing.xl),
      itemBuilder: (_, _) => const MatchAccordionShimmer(),
    );
  }

  if (state is FixturesFetched) {
    final matches = getList(state);

    if (state.matches.isEmpty) {
      return SliverFillRemaining(hasScrollBody: false, child: NoFixturesWidget());
    }

    return SliverList.separated(
      itemCount: matches.length,
      separatorBuilder: (_, _) => SizedBox(height: AppSpacing.xl),
      itemBuilder: (context, index) {
        return MatchAccordion(matchByTournament: matches[index], initiallyExpanded: true);
      },
    );
  }

  return const SliverFillRemaining(child: UnableToLoad());
}
