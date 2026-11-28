import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_stats_entity.dart';
import 'package:material_ui/material_ui.dart';

class PlayerStats extends StatelessWidget {
  const PlayerStats({super.key, required this.stats});

  final List<PlayerStatsEntity> stats;

  static const Map<String, int> _typeOrder = {'singles': 0, 'doubles': 1, 'mixed_doubles': 2};

  List<PlayerStatsEntity> _sortStats() {
    final sorted = List<PlayerStatsEntity>.of(stats);

    sorted.sort((a, b) {
      // Latest season first.
      final seasonA = int.tryParse(a.season) ?? 0;
      final seasonB = int.tryParse(b.season) ?? 0;

      final seasonComparison = seasonB.compareTo(seasonA);
      if (seasonComparison != 0) return seasonComparison;

      // Within the same season: Singles, Doubles, Mixed Doubles.
      final typeA = _typeOrder[a.type.toLowerCase()] ?? 99;
      final typeB = _typeOrder[b.type.toLowerCase()] ?? 99;

      return typeA.compareTo(typeB);
    });

    return sorted;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    final sortedStats = _sortStats();

    if (sortedStats.isEmpty) {
      return Center(
        child: Text(
          locale.noStats,
          style: AppFontStyle.bodyRegular.copyWith(
            color: colors.contentMuted,
            fontSize: isTablet ? AppSpacing.s14.unscaled : null,
          ),
        ),
      );
    }

    if (isTablet) {
      final leftColumn = <Widget>[];
      final rightColumn = <Widget>[];

      for (var i = 0; i < sortedStats.length; i++) {
        final card = Padding(
          padding: EdgeInsets.only(bottom: AppSpacing.s12.unscaled),
          child: _SeasonStatsCard(stats: sortedStats[i]),
        );
        if (i.isEven) {
          leftColumn.add(card);
        } else {
          rightColumn.add(card);
        }
      }

      return SingleChildScrollView(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(mainAxisSize: MainAxisSize.min, children: leftColumn),
            ),
            SizedBox(width: AppSpacing.sm.unscaled),
            Expanded(
              child: Column(mainAxisSize: MainAxisSize.min, children: rightColumn),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: EdgeInsets.zero,
      itemCount: sortedStats.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.62,
        crossAxisSpacing: AppSpacing.sm,
        mainAxisSpacing: AppSpacing.s12,
      ),
      itemBuilder: (context, index) {
        return _SeasonStatsCard(stats: sortedStats[index]);
      },
    );
  }
}

class _SeasonStatsCard extends StatelessWidget {
  const _SeasonStatsCard({required this.stats});

  final PlayerStatsEntity stats;

  String _value(String? value) {
    if (value == null || value.trim().isEmpty) return '—';
    return value;
  }

  String _typeLabel(String? type) {
    switch (type?.toLowerCase()) {
      case 'singles':
        return 'Singles';
      case 'doubles':
        return 'Doubles';
      case 'mixed_doubles':
        return 'Mixed Doubles';
      default:
        if (type == null || type.trim().isEmpty) return 'Unknown';
        return type
            .split('_')
            .map((part) => part.isEmpty ? part : '${part[0].toUpperCase()}${part.substring(1).toLowerCase()}')
            .join(' ');
    }
  }

  bool _hasCourtData(String? won, String? lost) {
    return (won != null && won.trim().isNotEmpty) || (lost != null && lost.trim().isNotEmpty);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Container(
      padding: EdgeInsets.all(isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
      decoration: BoxDecoration(
        color: colors.surfaceDefault,
        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Season and type.
          Row(
            children: [
              Icon(
                AppIcons.calendarMonthOutline,
                size: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                color: colors.contentSecondary,
              ),
              SizedBox(width: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
              Expanded(
                child: Text(
                  _value(stats.season),
                  style: AppFontStyle.heading5.copyWith(
                    color: colors.contentPrimary,
                    fontSize: isTablet ? AppSpacing.md.unscaled : null,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),

          Text(
            _typeLabel(stats.type),
            style: AppFontStyle.captionMedium.copyWith(
              color: colors.contentMuted,
              fontSize: isTablet ? AppSpacing.s12.unscaled : null,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

          Divider(height: 1, color: colors.borderSubtle),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

          // Ranking and titles.
          Row(
            children: [
              Expanded(
                child: _StatItem(
                  icon: AppIcons.leaderBoardOutline,
                  label: locale.rank,
                  value: _value(stats.rank),
                  isTablet: isTablet,
                ),
              ),
              SizedBox(width: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
              Expanded(
                child: _StatItem(
                  icon: AppIcons.emojiEvents,
                  label: locale.titles,
                  value: _value(stats.titles),
                  isTablet: isTablet,
                ),
              ),
            ],
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

          Divider(height: 1, color: colors.borderSubtle),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

          // Overall match record.
          Text(
            locale.matchRecord.toUpperCase(),
            style: AppFontStyle.captionCaps.copyWith(
              color: colors.contentMuted,
              fontSize: isTablet ? AppSpacing.s10.unscaled : null,
            ),
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

          Row(
            children: [
              Expanded(
                child: _MatchCount(
                  icon: AppIcons.circleCheck,
                  value: _value(stats.matchesWon),
                  color: colors.statusSuccess,
                  tooltip: locale.matchesWon,
                  isTablet: isTablet,
                ),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: _MatchCount(
                    icon: AppIcons.highlightOff,
                    value: _value(stats.matchesLost),
                    color: colors.contentMuted,
                    tooltip: locale.matchesLost,
                    isTablet: isTablet,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

          Divider(height: 1, color: colors.borderSubtle),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

          // Court-specific records.
          Text(
            locale.courtRecord.toUpperCase(),
            style: AppFontStyle.captionCaps.copyWith(
              color: colors.contentMuted,
              fontSize: isTablet ? AppSpacing.s10.unscaled : null,
            ),
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

          _CourtRecord(
            court: 'Hard',
            won: stats.hardWon,
            lost: stats.hardLost,
            hasData: _hasCourtData(stats.hardWon, stats.hardLost),
            isTablet: isTablet,
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

          _CourtRecord(
            court: 'Clay',
            won: stats.clayWon,
            lost: stats.clayLost,
            hasData: _hasCourtData(stats.clayWon, stats.clayLost),
            isTablet: isTablet,
          ),

          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),

          _CourtRecord(
            court: 'Grass',
            won: stats.grassWon,
            lost: stats.grassLost,
            hasData: _hasCourtData(stats.grassWon, stats.grassLost),
            isTablet: isTablet,
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.icon, required this.label, required this.value, this.isTablet = false});

  final IconData icon;
  final String label;
  final String value;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: isTablet ? AppSpacing.s10.unscaled : (AppSpacing.sm + AppSpacing.xxs),
              color: colors.contentMuted,
            ),
            SizedBox(width: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppFontStyle.captionSmall.copyWith(
                  color: colors.contentMuted,
                  fontSize: isTablet ? AppSpacing.s10.unscaled : null,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppFontStyle.heading4.copyWith(
            color: colors.contentPrimary,
            fontSize: isTablet ? AppSpacing.s18.unscaled : null,
          ),
        ),
      ],
    );
  }
}

class _MatchCount extends StatelessWidget {
  const _MatchCount({
    required this.icon,
    required this.value,
    required this.color,
    required this.tooltip,
    this.isTablet = false,
  });

  final IconData icon;
  final String value;
  final Color color;
  final String tooltip;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: isTablet ? AppSpacing.md.unscaled : AppSpacing.md, color: color),
          SizedBox(width: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
          Text(
            value,
            style: AppFontStyle.statNumeric.copyWith(color: color, fontSize: isTablet ? AppSpacing.s14.unscaled : null),
          ),
        ],
      ),
    );
  }
}

class _CourtRecord extends StatelessWidget {
  const _CourtRecord({
    required this.court,
    required this.won,
    required this.lost,
    required this.hasData,
    this.isTablet = false,
  });

  final String court;
  final String? won;
  final String? lost;
  final bool hasData;
  final bool isTablet;

  String _value(String? value) {
    if (value == null || value.trim().isEmpty) return '—';
    return value;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      children: [
        Expanded(
          child: Text(
            court,
            style: AppFontStyle.bodySmall.copyWith(
              color: colors.contentSecondary,
              fontSize: isTablet ? AppSpacing.s12.unscaled : null,
            ),
          ),
        ),
        if (hasData)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _value(won),
                style: AppFontStyle.labelMedium.copyWith(
                  color: colors.statusSuccess,
                  fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                ),
              ),
              Text(
                ' / ',
                style: AppFontStyle.captionSmall.copyWith(
                  color: colors.contentMuted,
                  fontSize: isTablet ? AppSpacing.s10.unscaled : null,
                ),
              ),
              Text(
                _value(lost),
                style: AppFontStyle.labelMedium.copyWith(
                  color: colors.contentSecondary,
                  fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                ),
              ),
            ],
          )
        else
          Text(
            '-',
            style: AppFontStyle.captionSmall.copyWith(
              color: colors.contentMuted,
              fontSize: isTablet ? AppSpacing.s10.unscaled : null,
            ),
          ),
      ],
    );
  }
}
