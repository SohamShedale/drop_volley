import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/presentation/bloc/match_details/match_details_bloc.dart';
import 'package:drop_volley/features/matches/presentation/widgets/collapsing_match_header_delegate.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_info.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_overview.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_points_tab.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_unavailable_view.dart';
import 'package:drop_volley/features/matches/presentation/widgets/pinned_tabs_delegate.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MatchDetailsScreen extends StatefulWidget {
  const MatchDetailsScreen({super.key, required this.tournamentName, required this.tournamentType, this.matchEntity});

  final String tournamentName;
  final String tournamentType;
  final MatchEntity? matchEntity;

  @override
  State<MatchDetailsScreen> createState() => _MatchDetailsScreenState();
}

class _MatchDetailsScreenState extends State<MatchDetailsScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  List<String> _gettabs(AppLocalizations locale) => [locale.info, locale.overview, locale.points];

  static const int _tabCount = 3;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabCount, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final tabs = _gettabs(locale);
    final topPadding = MediaQuery.of(context).padding.top;

    if (widget.matchEntity == null) {
      return const MatchUnavailableView();
    }

    return Scaffold(
      body: BlocProvider(
        create: (_) => getIt<MatchDetailsBloc>()..add(InitializeMatchDetails(widget.matchEntity!)),
        child: BlocBuilder<MatchDetailsBloc, MatchDetailsState>(
          builder: (context, state) {
            if (state is MatchDetailsLoaded) {
              final match = state.match;

              return NestedScrollView(
                headerSliverBuilder: (context, innerBoxIsScrolled) {
                  return [
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: CollapsingMatchHeaderDelegate(
                        topPadding: topPadding,
                        tournamentName: widget.tournamentName,
                        matchData: match,
                      ),
                    ),

                    SliverPersistentHeader(
                      pinned: true,
                      delegate: PinnedTabsDelegate(
                        tabBar: TabBar(
                          controller: _tabController,
                          isScrollable: true,
                          tabAlignment: TabAlignment.start,
                          indicatorSize: TabBarIndicatorSize.tab,
                          indicator: BoxDecoration(
                            color: colors.statusLive,
                            borderRadius: BorderRadius.circular(AppRadius.full),
                          ),
                          indicatorPadding: EdgeInsets.symmetric(vertical: AppSpacing.s6, horizontal: AppSpacing.xxs),
                          splashBorderRadius: BorderRadius.circular(AppRadius.full),
                          padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                          labelStyle: AppFontStyle.labelMedium.copyWith(color: colors.onPrimary),
                          unselectedLabelColor: colors.contentMuted,
                          dividerColor: Colors.transparent,
                          tabs: tabs.map((title) => Tab(height: AppSpacing.xxl, text: title)).toList(),
                        ),
                      ),
                    ),
                  ];
                },
                body: TabBarView(
                  controller: _tabController,
                  children: [
                    MatchInfo(
                      tournamentName: widget.tournamentName,
                      tournamentType: widget.tournamentType,
                      matchEntity: widget.matchEntity!,
                    ),
                    MatchOverview(matchEntity: match),
                    MatchPointsTab(matchEntity: match, isReversed: match.isLive),
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
