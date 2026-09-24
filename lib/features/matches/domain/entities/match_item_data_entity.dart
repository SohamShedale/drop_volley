import 'package:drop_volley/features/matches/domain/entities/match_player_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class MatchItemDataEntity extends Equatable {
  const MatchItemDataEntity({
    required this.statusText,
    required this.stageLocation,
    required this.playerA,
    required this.playerB,
    this.isLive = false,
    this.highlightColor,
  });

  final String statusText;
  final String stageLocation;
  final MatchPlayerEntity playerA;
  final MatchPlayerEntity playerB;
  final bool isLive;
  final Color? highlightColor;

  @override
  List<Object?> get props => [];
}
