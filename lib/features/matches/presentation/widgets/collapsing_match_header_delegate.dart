import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:drop_volley/app/theme/app_colors.dart';
import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/design_system/app_font_size.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/tennis_score_superscript_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/player_entity.dart';
import 'package:drop_volley/features/matches/presentation/helpers/matches_helpers.dart';
import 'package:drop_volley/features/player-profile/presentation/bottom_sheets/player_profile_sheet_helper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CollapsingMatchHeaderDelegate extends SliverPersistentHeaderDelegate {
  const CollapsingMatchHeaderDelegate({
    required this.topPadding,
    required this.tournamentName,
    required this.matchData,
    this.isTablet = false,
  });

  final double topPadding;
  final String tournamentName;
  final MatchEntity matchData;
  final bool isTablet;

  @override
  double get minExtent => kToolbarHeight + topPadding;

  @override
  double get maxExtent => (isTablet ? AppSpacing.s280.unscaled : 280.w) + topPadding;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final colors = context.colors;
    final locale = context.locale;
    final progress = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);

    return ColoredBox(
      color: colors.background,
      child: SafeArea(
        bottom: false,
        top: true,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 1. Expanded Hero Scorecard
            Positioned(
              top: kToolbarHeight,
              left: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
              right: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
              bottom: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
              child: Opacity(
                opacity: (1.0 - (progress * 1.5)).clamp(0.0, 1.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg),
                  child: OverflowBox(
                    alignment: Alignment.topCenter,
                    minHeight: 0,
                    maxHeight: double.infinity,
                    child: _ExpandedScoreCard(tournamentName: tournamentName, matchData: matchData, isTablet: isTablet),
                  ),
                ),
              ),
            ),

            // 2. Collapsed Dynamic App Bar Match Title
            Positioned(
              top: 0,
              left: isTablet ? AppSpacing.s56.unscaled : AppSpacing.s56,
              right: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
              height: kToolbarHeight,
              child: Opacity(
                opacity: ((progress - 0.6) * 2.5).clamp(0.0, 1.0),
                child: _CollapsedHeaderTitle(matchData: matchData, isTablet: isTablet),
              ),
            ),

            // 3. Screen Title ("Match Details")
            Positioned(
              top: 0,
              left: isTablet ? AppSpacing.s56.unscaled : AppSpacing.s56,
              height: kToolbarHeight,
              child: Opacity(
                opacity: (1.0 - (progress * 2.5)).clamp(0.0, 1.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    locale.matchDetails,
                    style: AppFontStyle.bodyLarge.copyWith(
                      color: colors.contentPrimary,
                      fontSize: isTablet ? AppSpacing.md.unscaled : null,
                    ),
                  ),
                ),
              ),
            ),

            // 4. Pinned Back Button
            Positioned(
              top: 0,
              left: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs,
              height: kToolbarHeight,
              child: Center(
                child: IconButton(
                  icon: Icon(AppIcons.arrowBack, size: isTablet ? AppSpacing.s20.unscaled : null),
                  color: colors.contentPrimary,
                  onPressed: context.pop,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant CollapsingMatchHeaderDelegate oldDelegate) =>
      oldDelegate.matchData != matchData ||
      oldDelegate.tournamentName != tournamentName ||
      oldDelegate.topPadding != topPadding ||
      oldDelegate.isTablet != isTablet;
}

// ---------------------------------------------------------------------------
// Expanded Scorecard
// ---------------------------------------------------------------------------

class _ExpandedScoreCard extends StatelessWidget {
  const _ExpandedScoreCard({required this.tournamentName, required this.matchData, this.isTablet = false});

  final String tournamentName;
  final MatchEntity matchData;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (:status, :statusColor) = matchStatus(locale: context.locale, colors: colors, data: matchData);

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceElevated,
        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.md.unscaled : AppRadius.lg),
      ),
      clipBehavior: Clip.antiAlias, // Prevents sub-pixel overflow fringes
      padding: EdgeInsets.all(isTablet ? AppSpacing.md.unscaled : AppSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Subheader: Tournament & Status Pill
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  tournamentName,
                  style: AppFontStyle.captionSmall.copyWith(
                    color: colors.contentMuted,
                    fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? AppSpacing.sm.unscaled : 8,
                  vertical: isTablet ? AppSpacing.xs.unscaled : 3,
                ),
                decoration: BoxDecoration(
                  color: colors.background,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: statusColor),
                ),
                child: Text(
                  status,
                  style: AppFontStyle.captionCaps.copyWith(
                    color: statusColor,
                    fontSize: isTablet ? AppSpacing.s10.unscaled : null,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),

          // Main Row: [Player A Column] - [Adaptive Score] - [Player B Column]
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _HeaderPlayerColumn(player: matchData.playerA, isWinner: matchData.playerA.isWinner, isTablet: isTablet),

              // Fitted to shrink automatically on 4-5 set matches without overflow
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: _CenterScoreDisplay(matchData: matchData, isTablet: isTablet),
                  ),
                ),
              ),

              _HeaderPlayerColumn(player: matchData.playerB, isWinner: matchData.playerB.isWinner, isTablet: isTablet),
            ],
          ),

          SizedBox(height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),

          // Footer: Round or Stage
          Text(
            matchData.tournamentRound ?? '',
            style: AppFontStyle.captionSmall.copyWith(
              color: colors.contentMuted,
              fontSize: isTablet ? AppSpacing.s12.unscaled : null,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Player Avatar + Name Column
// ---------------------------------------------------------------------------

class _HeaderPlayerColumn extends StatelessWidget {
  const _HeaderPlayerColumn({required this.player, required this.isWinner, this.isTablet = false});

  final PlayerEntity player;
  final bool? isWinner;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isEliminated = isWinner == false;

    // Standard bodyMedium text line height (typically ~18px to 20px).
    // Sizing for 2 lines (~38px) guarantees identical column bounds.
    final textStyle = AppFontStyle.bodyMedium.copyWith(
      color: isEliminated ? colors.contentMuted : colors.contentPrimary,
      decoration: isEliminated ? TextDecoration.lineThrough : TextDecoration.none,
      fontSize: isTablet ? AppSpacing.s14.unscaled : null,
    );

    return GestureDetector(
      onTap: () {
        unawaited(PlayerProfileSheet.show(context: context, playerId: player.playerId));
      },
      child: SizedBox(
        width: isTablet ? AppSpacing.s80.unscaled : 76.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 1. Avatar (Both will now align at the exact same Y position)
            Container(
              width: isTablet ? AppSpacing.s40.unscaled : AppSpacing.s40,
              height: isTablet ? AppSpacing.s40.unscaled : AppSpacing.s40,
              decoration: BoxDecoration(shape: BoxShape.circle, color: colors.surfaceDefault),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: player.photoUrl ?? AppConstants.placeholderImage,
                  fit: BoxFit.cover,
                  errorWidget: (_, _, _) => Icon(Icons.person, color: colors.contentMuted),
                ),
              ),
            ),
            SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),

            // 2. Fixed-height Text container sized for exactly 2 lines
            SizedBox(
              height: isTablet ? AppSpacing.s38.unscaled : 38.w,
              child: Align(
                alignment: Alignment.topCenter,
                child: Text(
                  player.name,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Adaptive Center Scores & Game Tracker
// ---------------------------------------------------------------------------

class _CenterScoreDisplay extends StatelessWidget {
  const _CenterScoreDisplay({required this.matchData, this.isTablet = false});

  final MatchEntity matchData;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final playerAScores = matchData.playerA.scores;
    final playerBScores = matchData.playerB.scores;

    final scoreFontSize = isTablet ? AppSpacing.s22.unscaled : AppFontSize.xl;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildSetScores(
              scores: playerAScores,
              isServing: matchData.playerA.isServing,
              isWinner: matchData.playerA.isWinner,
              colors: colors,
              scoreFontSize: scoreFontSize,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Text(
                ':',
                style: AppFontStyle.scoreNumeric.copyWith(color: colors.contentPrimary, fontSize: scoreFontSize),
              ),
            ),
            _buildSetScores(
              scores: playerBScores,
              isServing: matchData.playerB.isServing,
              isWinner: matchData.playerB.isWinner,
              colors: colors,
              scoreFontSize: scoreFontSize,
            ),
          ],
        ),
        if (matchData.isLive) ...[
          const SizedBox(height: 4),
          Text(
            'Game: ${matchData.playerA.currentGameScore} - ${matchData.playerB.currentGameScore}',
            style: AppFontStyle.captionLarge.copyWith(
              color: colors.statusLive,
              fontSize: isTablet ? AppSpacing.s12.unscaled : null,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }

  Widget _buildSetScores({
    required List<String> scores,
    required bool isServing,
    required bool? isWinner,
    required AppColors colors,
    required double scoreFontSize,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: scores.indexed.map((entry) {
        final (index, score) = entry;
        final isCurrentSet = index == scores.length - 1;
        final isServingThisSet = isCurrentSet && isServing;

        final Color scoreColor;
        if (matchData.isLive) {
          scoreColor = isServingThisSet ? colors.primary : colors.contentPrimary;
        } else {
          scoreColor = (isWinner ?? false) ? colors.contentPrimary : colors.contentMuted;
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2.0),
          child: Text(
            '${score.toTieBreakScore()}${isServingThisSet ? '*' : ''}',
            style: AppFontStyle.scoreNumeric.copyWith(color: scoreColor, fontSize: scoreFontSize),
          ),
        );
      }).toList(),
    );
  }
}

// ---------------------------------------------------------------------------
// Collapsed Header Title Widget
// ---------------------------------------------------------------------------

class _CollapsedHeaderTitle extends StatelessWidget {
  const _CollapsedHeaderTitle({required this.matchData, this.isTablet = false});

  final MatchEntity matchData;
  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final aScore = matchData.playerA.scores.lastOrNull ?? '-';
    final bScore = matchData.playerB.scores.lastOrNull ?? '-';

    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              matchData.playerA.name,
              style: AppFontStyle.bodyMedium.copyWith(
                color: colors.contentPrimary,
                fontSize: isTablet ? AppSpacing.s14.unscaled : null,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
            child: Text(
              '$aScore : $bScore',
              style: AppFontStyle.scoreNumeric.copyWith(
                color: colors.primary,
                fontSize: isTablet ? AppSpacing.s14.unscaled : null,
              ),
            ),
          ),
          Flexible(
            child: Text(
              matchData.playerB.name,
              style: AppFontStyle.bodyMedium.copyWith(
                color: colors.contentPrimary,
                fontSize: isTablet ? AppSpacing.s14.unscaled : null,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
