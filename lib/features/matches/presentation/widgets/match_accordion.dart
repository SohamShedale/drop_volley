import 'dart:async';
import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/domain/entities/match_item_data_entity.dart';
import 'package:drop_volley/features/matches/domain/entities/match_player_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MatchAccordion extends StatefulWidget {
  const MatchAccordion({
    super.key,
    required this.title,
    required this.subtitle,
    required this.matches,
    this.initiallyExpanded = false,
    this.onMatchTap,
  });

  final String title;
  final String subtitle;
  final List<MatchItemDataEntity> matches;
  final bool initiallyExpanded;
  final ValueChanged<MatchItemDataEntity>? onMatchTap;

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
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 280));

    final curve = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);

    _expandAnimation = curve;
    _rotateAnimation = Tween<double>(begin: 0.0, end: math.pi).animate(curve);

    if (!_isExpanded) {
      _controller.value = 1.0;
    }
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

    return Container(
      decoration: BoxDecoration(color: colors.surfaceDefault, borderRadius: BorderRadius.circular(AppRadius.md)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: colors.surfaceElevated,
            child: GestureDetector(
              onTap: _toggleExpansion,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.s14),
                child: Row(
                  children: [
                    Text(widget.title, style: AppFontStyle.bodyLarge.copyWith(color: colors.contentPrimary)),
                    SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        widget.subtitle,
                        style: AppFontStyle.labelMedium.copyWith(color: colors.contentSecondary),
                      ),
                    ),
                    if (!_isExpanded)
                      Text(
                        widget.matches.length.toString(),
                        style: AppFontStyle.labelMedium.copyWith(color: colors.contentSecondary),
                      ),
                    AnimatedBuilder(
                      animation: _rotateAnimation,
                      builder: (context, child) => Transform.rotate(angle: _rotateAnimation.value, child: child),
                      child: Icon(AppIcons.chevronDownRounded, color: colors.contentMuted),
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
              itemCount: widget.matches.length,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (_, _) => Divider(height: 1, thickness: 1, color: colors.surfaceElevated),
              itemBuilder: (context, index) {
                return _MatchItemRow(
                  data: widget.matches[index],
                  onTap: () => widget.onMatchTap?.call(widget.matches[index]),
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

  final MatchItemDataEntity data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final statusColor = data.isLive ? (data.highlightColor ?? colors.primary) : colors.contentMuted;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(data.statusText, style: AppFontStyle.captionSmall.copyWith(color: statusColor)),
                ),
                Text(data.stageLocation, style: AppFontStyle.captionSmall.copyWith(color: colors.contentMuted)),
              ],
            ),
            SizedBox(height: AppSpacing.s10),
            _PlayerScoreRow(player: data.playerA, isLive: data.isLive),
            SizedBox(height: AppSpacing.sm),
            _PlayerScoreRow(player: data.playerB, isLive: data.isLive),
          ],
        ),
      ),
    );
  }
}

class _PlayerScoreRow extends StatelessWidget {
  const _PlayerScoreRow({required this.player, required this.isLive});

  final MatchPlayerEntity player;
  final bool isLive;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              // TODO: change this as per playe photo or placeholder image
              Container(
                width: AppSpacing.lg,
                height: AppSpacing.lg,
                decoration: BoxDecoration(shape: BoxShape.circle, color: colors.surfaceElevated),
                child: ClipOval(
                  child: CachedNetworkImage(imageUrl: player.photoUrl, fit: BoxFit.cover),
                ),
              ),
              SizedBox(width: AppSpacing.sm),

              Expanded(
                child: Text(
                  '${player.name}${player.rank != null ? ' [${player.rank}]' : ''}',
                  style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),

        if (player.scores.isNotEmpty)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: player.scores.map((score) {
              final isCurrentLiveSet = isLive && score.contains('*');

              return Container(
                width: AppSpacing.lg,
                alignment: Alignment.centerRight,
                child: Text(
                  score,
                  style: AppFontStyle.scoreNumeric.copyWith(
                    color: isCurrentLiveSet ? colors.primary : colors.contentMuted,
                  ),
                ),
              );
            }).toList(),
          ),
      ],
    );
  }
}
