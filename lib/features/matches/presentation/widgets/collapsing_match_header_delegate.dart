import 'package:cached_network_image/cached_network_image.dart';
import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/design_system/app_font_size.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/presentation/helpers/match_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CollapsingMatchHeaderDelegate extends SliverPersistentHeaderDelegate {
  const CollapsingMatchHeaderDelegate({required this.topPadding, required this.tournamentName, this.matchData});

  final double topPadding;
  final String tournamentName;
  final MatchEntity? matchData;

  @override
  double get minExtent => kToolbarHeight + topPadding;

  @override
  double get maxExtent => 280.w + topPadding;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final colors = context.colors;
    final locale = context.locale;

    final progress = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);

    return SafeArea(
      bottom: false,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: (1.0 - (progress * 1.5)).clamp(0.0, 1.0),
            child: Padding(
              padding: EdgeInsetsGeometry.fromLTRB(AppSpacing.md, kToolbarHeight, AppSpacing.md, AppSpacing.md),
              child: _buildExpandedScoreCard(context),
            ),
          ),

          Positioned(
            top: 0,
            left: 56,
            right: AppSpacing.md,
            height: kToolbarHeight,
            child: Opacity(
              opacity: ((progress - 0.6) * 2.5).clamp(0.0, 1.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    Text('C. Alcaraz', style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                      child: Text('5* : 3', style: AppFontStyle.scoreNumeric.copyWith(color: colors.primary)),
                    ),
                    Text('J. Sinner', style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary)),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            top: 0,
            left: AppSpacing.s56,
            height: kToolbarHeight,
            child: Opacity(
              opacity: (1.0 - (progress * 2.5)).clamp(0.0, 1.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(locale.matchDetails, style: AppFontStyle.bodyLarge.copyWith(color: colors.contentPrimary)),
              ),
            ),
          ),

          Positioned(
            top: 0,
            left: 4,
            height: kToolbarHeight,
            child: Center(
              child: IconButton(
                icon: const Icon(AppIcons.arrowBack),
                color: colors.contentPrimary,
                onPressed: context.pop,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandedScoreCard(BuildContext context) {
    if (matchData == null) return SizedBox.shrink();

    final colors = context.colors;
    final (:status, :statusColor) = matchStatus(locale: context.locale, colors: colors, data: matchData!);
    final playerAName = matchData!.playerA.name;
    final playerBName = matchData!.playerB.name;
    final playerAScore = matchData!.playerA.scores;
    final playerBScore = matchData!.playerB.scores;
    final playerAImage = matchData!.playerA.photoUrl;
    final playerBImage = matchData!.playerB.photoUrl;
    final isPlayerAServing = matchData!.playerA.isServing;
    final isPlayerBServing = matchData!.playerB.isServing;
    final playerACurrentGameScore = matchData!.playerA.currentGameScore;
    final playerBCurrentGameScore = matchData!.playerB.currentGameScore;
    final isPlayerAWinner = matchData!.playerA.isWinner;
    final isPlayerBWinner = matchData!.playerB.isWinner;

    return Container(
      decoration: BoxDecoration(color: colors.surfaceElevated, borderRadius: BorderRadius.circular(AppRadius.lg)),
      padding: EdgeInsets.all(AppSpacing.md),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(tournamentName, style: AppFontStyle.captionSmall.copyWith(color: colors.contentMuted)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: colors.background,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: statusColor),
                ),
                child: Text(status, style: AppFontStyle.captionCaps.copyWith(color: statusColor)),
              ),
            ],
          ),

          // Player avatars, names, and set scores
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Player A
              Column(
                children: [
                  Container(
                    width: AppSpacing.s40,
                    height: AppSpacing.s40,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: colors.surfaceDefault),
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: playerAImage ?? AppConstants.placeholderImage,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.xs),
                  SizedBox(
                    width: 90.w,
                    child: Text(
                      playerAName,
                      textAlign: TextAlign.center,
                      maxLines: 5,
                      style: AppFontStyle.bodyMedium.copyWith(
                        decoration: (isPlayerAWinner == null)
                            ? TextDecoration.none
                            : (!isPlayerAWinner)
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                  ),
                ],
              ),

              // Sets & Current Game Score
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      ...playerAScore.indexed.map((entry) {
                        final (index, score) = entry;
                        final isCurrentLast = index == playerAScore.length - 1;
                        final isServingThisSet = isCurrentLast && isPlayerAServing;
                        final scoreColor = (matchData?.isLive ?? false)
                            ? isServingThisSet
                                  ? colors.primary
                                  : colors.contentPrimary
                            : (isPlayerAWinner ?? false)
                            ? colors.contentPrimary
                            : colors.contentMuted;

                        return Padding(
                          padding: EdgeInsets.only(right: AppSpacing.xs),
                          child: Text(
                            '$score ${isServingThisSet ? '*' : ''}',
                            style: AppFontStyle.scoreNumeric.copyWith(color: scoreColor, fontSize: AppFontSize.xl),
                          ),
                        );
                      }),
                      Text(
                        ' : ',
                        style: AppFontStyle.scoreNumeric.copyWith(
                          color: colors.contentPrimary,
                          fontSize: AppFontSize.xl,
                        ),
                      ),
                      ...playerBScore.indexed.map((entry) {
                        final (index, score) = entry;
                        final isCurrentLast = index == playerBScore.length - 1;
                        final isServingThisSet = isCurrentLast && isPlayerBServing;
                        final scoreColor = (matchData?.isLive ?? false)
                            ? isServingThisSet
                                  ? colors.primary
                                  : colors.contentPrimary
                            : (isPlayerBWinner ?? false)
                            ? colors.contentPrimary
                            : colors.contentMuted;

                        return Padding(
                          padding: EdgeInsets.only(left: AppSpacing.xs),
                          child: Text(
                            '$score ${isServingThisSet ? '*' : ''}',
                            style: AppFontStyle.scoreNumeric.copyWith(color: scoreColor, fontSize: AppFontSize.xl),
                          ),
                        );
                      }),
                    ],
                  ),
                  if (matchData?.isLive ?? false)
                    Text(
                      'Game : $playerACurrentGameScore - $playerBCurrentGameScore',
                      style: AppFontStyle.captionLarge.copyWith(color: colors.statusLive),
                    ),
                ],
              ),

              // Player B
              Column(
                children: [
                  Container(
                    width: AppSpacing.s40,
                    height: AppSpacing.s40,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: colors.surfaceDefault),
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: playerBImage ?? AppConstants.placeholderImage,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.xs),
                  SizedBox(
                    width: 90.w,
                    child: Text(
                      playerBName,
                      textAlign: TextAlign.center,
                      maxLines: 5,
                      style: AppFontStyle.bodyMedium.copyWith(
                        decoration: (isPlayerBWinner == null)
                            ? TextDecoration.none
                            : (!isPlayerBWinner)
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Stadium footer
          Text(matchData?.tournamentRound ?? '', style: AppFontStyle.captionSmall.copyWith(color: colors.contentMuted)),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant CollapsingMatchHeaderDelegate oldDelegate) => true;
}
