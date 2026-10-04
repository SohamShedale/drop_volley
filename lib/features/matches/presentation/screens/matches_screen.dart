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
import 'package:drop_volley/features/matches/presentation/bloc/date_filter/date_selection_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/fixtures/fixtures_bloc.dart';
import 'package:drop_volley/features/matches/presentation/cubit/live_cubit.dart';
import 'package:drop_volley/features/matches/presentation/widgets/date_fixtures_page.dart';
import 'package:drop_volley/features/matches/presentation/widgets/horizontal_date_list.dart';
import 'package:drop_volley/features/matches/presentation/widgets/live_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> with WidgetsBindingObserver {
  late final PageController _pageController;
  bool _isPageAnimating = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    final dateState = context.read<DateSelectionBloc>().state;
    final initialIndex = dateState.windowDates.indexWhere((d) => d == dateState.selectedDate);
    _pageController = PageController(initialPage: initialIndex != -1 ? initialIndex : 0);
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
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _openCalendarPicker(BuildContext context) async {
    final bloc = context.read<DateSelectionBloc>();
    final initialDate = bloc.state.selectedDate;

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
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

  void _deactivateLiveIfActive() {
    final liveCubit = context.read<LiveCubit>();
    if (liveCubit.state.isLive) {
      liveCubit.setLiveStatus(false);
    }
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
          listener: (context, state) async {
            final targetIndex = state.windowDates.indexWhere((d) => d == state.selectedDate);

            if (targetIndex != -1 && _pageController.hasClients) {
              if ((_pageController.page?.round() ?? -1) != targetIndex) {
                _isPageAnimating = true;
                await _pageController
                    .animateToPage(
                      targetIndex,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOutCubic,
                    )
                    .then((_) => _isPageAnimating = false);
              }
            }

            if (context.mounted) context.read<FixturesBloc>().add(FetchFixtures(dateTime: state.selectedDate));
          },
        ),
        BlocListener<FixturesBloc, FixturesState>(
          listener: (context, state) {
            if (state is FixturesFetchedError) {
              unawaited(getIt<SnackbarService>().showError(context, state.failure.localized(locale)));
            }
          },
          child: const SizedBox.shrink(),
        ),
      ],
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: Padding(
            padding: EdgeInsets.only(left: AppSpacing.lg, right: AppSpacing.s12),
            child: AppBar(
              centerTitle: false,
              automaticallyImplyLeading: false,
              titleSpacing: 0,
              title: Row(
                children: [
                  Text(
                    'DropVolley',
                    style: AppFontStyle.barndLogo.copyWith(
                      color: colors.contentPrimary,
                      fontWeight: FontWeight.w400,
                      fontSize: AppFontSize.xxl,
                    ),
                  ),
                  SizedBox(width: AppSpacing.s12),
                  const LiveIndicator(),
                ],
              ),
              actions: [
                IconButton(onPressed: () {}, icon: const Icon(AppIcons.searchOutline), style: iconButtonStyle),
                IconButton(
                  onPressed: () => _openCalendarPicker(context),
                  icon: const Icon(AppIcons.calendarMonthOutline),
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
                child: BlocBuilder<DateSelectionBloc, DateSelectionState>(
                  buildWhen: (previous, current) => previous.windowDates != current.windowDates,
                  builder: (context, dateState) {
                    return PageView.builder(
                      controller: _pageController,
                      physics: const PageScrollPhysics(),
                      itemCount: dateState.windowDates.length,
                      onPageChanged: (pageIndex) {
                        if (_isPageAnimating) return;

                        final targetDate = dateState.windowDates[pageIndex];
                        _deactivateLiveIfActive();

                        context.read<DateSelectionBloc>().add(DateSelected(targetDate));
                      },
                      itemBuilder: (context, index) {
                        final pageDate = dateState.windowDates[index];

                        return DateFixturesPage(date: pageDate, onRefresh: () => _handleRefresh(context));
                      },
                    );
                  },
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
