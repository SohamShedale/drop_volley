import 'package:drop_volley/core/design_system/app_font_size.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:drop_volley/core/widgets/app_refresh_indicator.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/player_entity.dart';
import 'package:drop_volley/features/matches/presentation/bloc/date_filter/date_selection_bloc.dart';
import 'package:drop_volley/features/matches/presentation/widgets/horizontal_date_list.dart';
import 'package:drop_volley/features/matches/presentation/widgets/live_indicator.dart';
import 'package:drop_volley/features/matches/presentation/widgets/match_accordion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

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

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    final iconButtonStyle = IconButton.styleFrom(
      backgroundColor: colors.surfaceDefault,
      foregroundColor: colors.contentPrimary,
      shape: const CircleBorder(),
    );

    return Scaffold(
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
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.s20),
                child: BlocBuilder<DateSelectionBloc, DateSelectionState>(
                  builder: (context, state) {
                    return AppRefreshIndicator(
                      onRefresh: () async {},
                      child: ListView.builder(
                        itemCount: 1,
                        itemBuilder: (context, index) {
                          // TODO: change data and [MatchAccordion] widget for all formats (singles, doubles)
                          return MatchAccordion(
                            matchByTournament: MatchByTournamentEntity(
                              tournamentId: '',
                              tournamentName: 'title',
                              tournamentType: 'subtitle',
                              matches: [
                                MatchEntity(
                                  matchId: '',
                                  matchStatus: 'LIVE • SET 3',
                                  stageLocation: 'Quarterfinal • Arthur Ashe',
                                  playerA: PlayerEntity(
                                    name: 'C. Alcaraz',
                                    playerId: '',
                                    rank: 1,
                                    isServing: true,
                                    scores: ['6', '4', '5*'],
                                  ),
                                  playerB: PlayerEntity(
                                    name: 'J. Sinner',
                                    playerId: '',
                                    rank: 2,
                                    scores: ['3', '6', '4'],
                                  ),
                                ),
                                MatchEntity(
                                  matchId: '',
                                  matchStatus: 'TODAY, 19:30',
                                  stageLocation: 'Quarterfinal • Louis Armstrong',
                                  playerA: PlayerEntity(name: 'N. Djokovic', playerId: '', rank: 3),
                                  playerB: PlayerEntity(name: 'A. Zverev', playerId: '', rank: 4),
                                ),
                                MatchEntity(
                                  matchId: '',
                                  matchStatus: 'FT (Finished)',
                                  stageLocation: 'Quarterfinal • Grandstand',
                                  playerA: PlayerEntity(
                                    name: 'D. Medvedev',
                                    playerId: '',
                                    rank: 5,
                                    scores: ['6', '7⁷', '6'],
                                  ),
                                  playerB: PlayerEntity(
                                    name: 'H. Rune',
                                    playerId: '',
                                    rank: 8,
                                    scores: ['4', '6⁵', '3'],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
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
    );
  }
}
