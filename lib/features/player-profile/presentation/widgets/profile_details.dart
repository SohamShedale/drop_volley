import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_profile_entity.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/player_details_header.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/player_stats.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/player_tournaments.dart';
import 'package:material_ui/material_ui.dart';

class ProfileDetails extends StatelessWidget {
  const ProfileDetails({super.key, required this.player});

  final PlayerProfileEntity player;

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),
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
            labelStyle: AppFontStyle.labelMedium.copyWith(fontSize: isTablet ? AppSpacing.s14.unscaled : null),
            unselectedLabelStyle: AppFontStyle.labelMedium.copyWith(
              fontSize: isTablet ? AppSpacing.s14.unscaled : null,
            ),
            labelPadding: EdgeInsets.symmetric(horizontal: isTablet ? AppSpacing.s20.unscaled : 20),
            tabs: [
              Tab(text: locale.stats),
              Tab(text: locale.tournament),
            ],
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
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
