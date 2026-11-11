import 'dart:async';
import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:drop_volley/app/router/app_path_parameters.dart';
import 'package:drop_volley/app/router/route_names.dart';
import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/design_system/app_font_size.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/tennis_score_superscript_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/domain/entities/match_by_tournament_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/player_entity.dart';
import 'package:drop_volley/features/matches/presentation/helpers/matches_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class MatchAccordion extends StatefulWidget {
  const MatchAccordion({
    super.key,
    required this.matchByTournament,
    this.initiallyExpanded = false,
    this.titleOverride,
    this.showTournamentType = true,
    this.onMatchTap,
  });

  final MatchByTournamentEntity matchByTournament;
  final bool initiallyExpanded;

  final String? titleOverride;
  final bool showTournamentType;
  final ValueChanged<MatchEntity>? onMatchTap;

  @override
  State<MatchAccordion> createState() => _MatchAccordionState();
}

class _MatchAccordionState extends State<MatchAccordion> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _expandAnimation;
  late final Animation<double> _rotateAnimation;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
      value: _isExpanded ? 1.0 : 0.0,
    );

    final curve = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);

    _expandAnimation = curve;
    _rotateAnimation = Tween<double>(begin: 0.0, end: math.pi).animate(curve);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleExpansion() {
    unawaited(HapticFeedback.lightImpact());

    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final matches = widget.matchByTournament.matches;

    return Container(
      decoration: BoxDecoration(color: colors.surfaceDefault, borderRadius: BorderRadius.circular(AppRadius.md)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: colors.surfaceElevated,
            child: InkWell(
              onTap: _toggleExpansion,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.s14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // TODO: Add tour image.
                    Column(
                      spacing: AppSpacing.xs,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.titleOverride ?? widget.matchByTournament.tournamentName,
                          style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
                        ),
                        if (widget.showTournamentType)
                          Text(
                            widget.matchByTournament.tournamentType,
                            style: AppFontStyle.captionMedium.copyWith(color: colors.contentSecondary),
                          ),
                      ],
                    ),
                    Row(
                      spacing: AppSpacing.sm,
                      children: [
                        if (!_isExpanded)
                          Text(
                            matches.length.toString(),
                            style: AppFontStyle.labelMedium.copyWith(color: colors.contentSecondary),
                          ),
                        AnimatedBuilder(
                          animation: _rotateAnimation,
                          builder: (context, child) => Transform.rotate(angle: _rotateAnimation.value, child: child),
                          child: Icon(AppIcons.chevronDownRounded, color: colors.contentMuted),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizeTransition(
            sizeFactor: _expandAnimation,
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: matches.length,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (_, _) => Divider(height: 1, thickness: 1, color: colors.surfaceElevated),
              itemBuilder: (context, index) {
                final match = matches[index];

                return _MatchItemRow(
                  data: match,
                  onTap: () {
                    final callback = widget.onMatchTap;

                    if (callback != null) {
                      callback(match);
                      return;
                    }

                    context.goNamed(
                      RouteNames.matchDetails,
                      pathParameters: {AppPathParameters.tournamentName: widget.matchByTournament.tournamentName},
                      queryParameters: {AppPathParameters.tournamentType: widget.matchByTournament.tournamentType},
                      extra: matches[index],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _MatchItemRow extends StatelessWidget {
  const _MatchItemRow({required this.data, this.onTap});

  final MatchEntity data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    final (:status, :statusColor) = matchStatus(locale: locale, colors: colors, data: data);
    final hasTournamentRound = data.tournamentRound?.isNotEmpty ?? false;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (status.isNotEmpty)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      status,
                      style: AppFontStyle.captionSmall.copyWith(
                        color: statusColor,
                        fontWeight: data.isLive ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                  if (hasTournamentRound)
                    Text(data.tournamentRound!, style: AppFontStyle.captionSmall.copyWith(color: colors.contentMuted)),
                ],
              ),
            SizedBox(height: AppSpacing.s10),

            _PlayerScoreRow(player: data.playerA),
            SizedBox(height: AppSpacing.sm),
            _PlayerScoreRow(player: data.playerB),
          ],
        ),
      ),
    );
  }
}

class _PlayerScoreRow extends StatelessWidget {
  const _PlayerScoreRow({required this.player});

  final PlayerEntity player;

  @override
  Widget build(BuildContext context) {
    final setScoreWidth = AppSpacing.s20;
    final gameScoreWidth = AppSpacing.s36;

    final colors = context.colors;
    final isWinner = player.isWinner;
    final textColor = (isWinner == null)
        ? colors.contentPrimary
        : (!isWinner)
        ? colors.contentMuted
        : colors.contentPrimary;

    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                width: AppSpacing.lg,
                height: AppSpacing.lg,
                decoration: BoxDecoration(shape: BoxShape.circle, color: colors.surfaceElevated),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: player.photoUrl ?? AppConstants.placeholderImage,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.sm),

              if (player.isServing)
                Text(
                  '*',
                  style: AppFontStyle.scoreNumeric.copyWith(color: colors.primary, fontSize: AppFontSize.xl),
                ),

              Expanded(
                child: Text(
                  '${player.name}${player.rank != null ? ' [${player.rank}]' : ''}',
                  style: AppFontStyle.bodyMedium.copyWith(
                    color: textColor,
                    decoration: (isWinner == null)
                        ? TextDecoration.none
                        : (!isWinner)
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),

        if (player.scores.isNotEmpty)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...player.scores.map((score) {
                return Container(
                  width: setScoreWidth,
                  alignment: Alignment.centerRight,
                  child: Text(
                    score.toTieBreakScore(),
                    style: AppFontStyle.scoreNumeric.copyWith(color: colors.contentMuted),
                  ),
                );
              }),

              if (player.currentGameScore != null)
                SizedBox(
                  width: gameScoreWidth,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      '(${player.currentGameScore})',
                      style: AppFontStyle.timerNumeric.copyWith(color: colors.primary),
                    ),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
