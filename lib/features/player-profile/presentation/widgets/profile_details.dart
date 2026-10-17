import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_profile_entity.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/player_details_header.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/player_stats.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/player_tournaments.dart';
import 'package:flutter/material.dart';

class ProfileDetails extends StatelessWidget {
  const ProfileDetails({super.key, required this.player});

  final PlayerProfileEntity player;

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final colors = context.colors;

    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: PlayerDetailsHeader(player: player),
          ),

          TabBar(
            dividerColor: colors.borderSubtle,
            dividerHeight: 1,
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorWeight: 2,
            indicatorColor: colors.primary,
            splashFactory: NoSplash.splashFactory,
            overlayColor: const WidgetStatePropertyAll(Colors.transparent),
            labelColor: colors.primary,
            unselectedLabelColor: colors.contentMuted,
            labelStyle: AppFontStyle.labelMedium,
            unselectedLabelStyle: AppFontStyle.labelMedium,
            labelPadding: const EdgeInsets.symmetric(horizontal: 20),
            tabs: [
              Tab(text: locale.stats),
              Tab(text: locale.tournament),
            ],
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: AppSpacing.sm,
                top: AppSpacing.sm,
                right: AppSpacing.sm,
                bottom: AppSpacing.s80,
              ),
              child: TabBarView(
                children: [
                  PlayerStats(stats: player.stats),
                  PlayerTournaments(tournaments: player.tournaments),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
