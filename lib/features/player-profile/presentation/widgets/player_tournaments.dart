import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_tournaments_entity.dart';
import 'package:flutter/material.dart';

class PlayerTournaments extends StatelessWidget {
  const PlayerTournaments({super.key, required this.tournaments});

  final List<PlayerTournamentsEntity> tournaments;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    if (tournaments.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(AppIcons.emojiEvents, size: AppSpacing.xxl, color: colors.contentMuted),
            SizedBox(height: AppSpacing.md),
            Text(locale.noTournaments, style: AppFontStyle.bodyMedium.copyWith(color: colors.contentSecondary)),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: tournaments.length,
      separatorBuilder: (_, _) => SizedBox(height: AppSpacing.sm),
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

    final hasPrize = tournament.prize != null && tournament.prize!.trim().isNotEmpty;

    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceDefault,
        borderRadius: BorderRadius.circular(AppRadius.md),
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
                width: AppSpacing.xl,
                height: AppSpacing.xl,
                decoration: BoxDecoration(
                  color: colors.surfaceVariant,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Icon(AppIcons.emojiEvents, size: AppSpacing.md, color: colors.primary),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _value(tournament.name),
                      style: AppFontStyle.bodyLargeBold.copyWith(color: colors.contentPrimary),
                    ),
                    SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Icon(
                          AppIcons.calendarMonthOutline,
                          size: AppSpacing.sm + AppSpacing.xxs,
                          color: colors.contentMuted,
                        ),
                        SizedBox(width: AppSpacing.xs),
                        Text(
                          _value(tournament.season),
                          style: AppFontStyle.captionMedium.copyWith(color: colors.contentSecondary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: AppSpacing.md),

          Divider(height: 1, color: colors.borderSubtle),

          SizedBox(height: AppSpacing.md),

          // Tournament type and surface.
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              _TournamentTag(icon: Icons.sports_tennis_outlined, label: _formatLabel(tournament.type)),
              _TournamentTag(icon: _surfaceIcon(tournament.surface), label: _formatLabel(tournament.surface)),
            ],
          ),

          if (hasPrize) ...[
            SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Icon(AppIcons.wallet, size: AppSpacing.md, color: colors.contentMuted),
                SizedBox(width: AppSpacing.xs),
                Text(locale.prizeMoney, style: AppFontStyle.bodySmall.copyWith(color: colors.contentSecondary)),
                const Spacer(),
                Text(tournament.prize!, style: AppFontStyle.labelLarge.copyWith(color: colors.contentPrimary)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _TournamentTag extends StatelessWidget {
  const _TournamentTag({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
      decoration: BoxDecoration(color: colors.surfaceVariant, borderRadius: BorderRadius.circular(AppRadius.sm)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: AppSpacing.sm + AppSpacing.xxs, color: colors.contentSecondary),
          SizedBox(width: AppSpacing.xs),
          Text(label, style: AppFontStyle.labelMedium.copyWith(color: colors.contentSecondary)),
        ],
      ),
    );
  }
}
