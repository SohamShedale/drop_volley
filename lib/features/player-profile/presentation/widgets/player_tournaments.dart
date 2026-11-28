import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_tournaments_entity.dart';
import 'package:material_ui/material_ui.dart';

class PlayerTournaments extends StatelessWidget {
  const PlayerTournaments({super.key, required this.tournaments});

  final List<PlayerTournamentsEntity> tournaments;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    if (tournaments.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              AppIcons.emojiEvents,
              size: isTablet ? AppSpacing.xxl.unscaled : AppSpacing.xxl,
              color: colors.contentMuted,
            ),
            SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
            Text(
              locale.noTournaments,
              style: AppFontStyle.bodyMedium.copyWith(
                color: colors.contentSecondary,
                fontSize: isTablet ? AppSpacing.s14.unscaled : null,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: tournaments.length,
      separatorBuilder: (_, _) => SizedBox(height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
      itemBuilder: (context, index) {
        return _TournamentCard(tournament: tournaments[index]);
      },
    );
  }
}

class _TournamentCard extends StatelessWidget {
  const _TournamentCard({required this.tournament});

  final PlayerTournamentsEntity tournament;

  String _value(String? value) {
    if (value == null || value.trim().isEmpty) return '—';
    return value.trim();
  }

  String _formatLabel(String? value) {
    if (value == null || value.trim().isEmpty) return 'Unknown';

    return value
        .split('_')
        .map((word) => word.isEmpty ? word : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}')
        .join(' ');
  }

  IconData _surfaceIcon(String? surface) {
    switch (surface?.toLowerCase()) {
      case 'hard':
        return Icons.sports_tennis_outlined;
      case 'clay':
        return Icons.terrain_outlined;
      case 'grass':
        return Icons.grass_outlined;
      default:
        return Icons.sports_tennis_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    final hasPrize = tournament.prize != null && tournament.prize!.trim().isNotEmpty;

    return Container(
      padding: EdgeInsets.all(isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceDefault,
        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tournament name and season.
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: isTablet ? AppSpacing.xl.unscaled : AppSpacing.xl,
                height: isTablet ? AppSpacing.xl.unscaled : AppSpacing.xl,
                decoration: BoxDecoration(
                  color: colors.surfaceVariant,
                  borderRadius: BorderRadius.circular(isTablet ? AppSpacing.xs.unscaled : AppRadius.sm),
                ),
                child: Icon(
                  AppIcons.emojiEvents,
                  size: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                  color: colors.primary,
                ),
              ),
              SizedBox(width: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _value(tournament.name),
                      style: AppFontStyle.bodyLargeBold.copyWith(
                        color: colors.contentPrimary,
                        fontSize: isTablet ? AppSpacing.md.unscaled : null,
                      ),
                    ),
                    SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
                    Row(
                      children: [
                        Icon(
                          AppIcons.calendarMonthOutline,
                          size: isTablet ? AppSpacing.s10.unscaled : (AppSpacing.sm + AppSpacing.xxs),
                          color: colors.contentMuted,
                        ),
                        SizedBox(width: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
                        Text(
                          _value(tournament.season),
                          style: AppFontStyle.captionMedium.copyWith(
                            color: colors.contentSecondary,
                            fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),

          Divider(height: 1, color: colors.borderSubtle),

          SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),

          // Tournament type and surface.
          Wrap(
            spacing: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
            runSpacing: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
            children: [
              _TournamentTag(
                icon: Icons.sports_tennis_outlined,
                label: _formatLabel(tournament.type),
                isTablet: isTablet,
              ),
              _TournamentTag(
                icon: _surfaceIcon(tournament.surface),
                label: _formatLabel(tournament.surface),
                isTablet: isTablet,
              ),
            ],
          ),

          if (hasPrize) ...[
            SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
            Row(
              children: [
                Icon(
                  AppIcons.wallet,
                  size: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                  color: colors.contentMuted,
                ),
                SizedBox(width: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
                Text(
                  locale.prizeMoney,
                  style: AppFontStyle.bodySmall.copyWith(
                    color: colors.contentSecondary,
                    fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                  ),
                ),
                const Spacer(),
                Text(
                  tournament.prize!,
                  style: AppFontStyle.labelLarge.copyWith(
                    color: colors.contentPrimary,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _TournamentTag extends StatelessWidget {
  const _TournamentTag({required this.icon, required this.label, this.isTablet = false});

  final IconData icon;
  final String label;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
        vertical: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceVariant,
        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.xs.unscaled : AppRadius.sm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: isTablet ? AppSpacing.s10.unscaled : (AppSpacing.sm + AppSpacing.xxs),
            color: colors.contentSecondary,
          ),
          SizedBox(width: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
          Text(
            label,
            style: AppFontStyle.labelMedium.copyWith(
              color: colors.contentSecondary,
              fontSize: isTablet ? AppSpacing.s12.unscaled : null,
            ),
          ),
        ],
      ),
    );
  }
}
