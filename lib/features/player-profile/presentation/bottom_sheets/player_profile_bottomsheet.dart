import 'package:cached_network_image/cached_network_image.dart';
import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/age_calculator_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/dynamic_country_flag.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_profile_entity.dart';
import 'package:drop_volley/features/player-profile/presentation/bloc/player_profile_details_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PlayerProfileBottomsheet extends StatelessWidget {
  const PlayerProfileBottomsheet({super.key, required this.playerId});

  final int playerId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PlayerProfileDetailsBloc>()..add(FetchPlayerProfile(playerId: playerId)),
      child: const _PlayerProfileDetails(),
    );
  }
}

class _PlayerProfileDetails extends StatelessWidget {
  const _PlayerProfileDetails();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlayerProfileDetailsBloc, PlayerProfileDetailsState>(
      builder: (context, state) {
        return switch (state) {
          PlayerProfileDetailsInitial() || LoadingPlayerDetails() => const Placeholder(),

          FetchedPlayerDetails() => _buildProfile(context, state.playerDetails),

          FetchedDetailsFailure() => Placeholder(),
        };
      },
    );
  }

  Widget _buildProfile(BuildContext context, PlayerProfileEntity player) {
    final colors = context.colors;
    final locale = context.locale;

    return Padding(
      padding: EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          Row(
            spacing: AppSpacing.xxl,
            children: [
              Container(
                width: AppSpacing.s80,
                height: AppSpacing.s80,
                decoration: BoxDecoration(shape: BoxShape.circle, color: colors.surfaceDefault),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: player.profileImage ?? AppConstants.placeholderImage,
                    fit: BoxFit.cover,
                    errorWidget: (_, _, _) => Icon(Icons.person, color: colors.contentMuted),
                  ),
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(player.fullName, style: AppFontStyle.heading3.copyWith(color: colors.contentPrimary)),
                  Row(
                    spacing: AppSpacing.sm,
                    children: [
                      Text(player.country, style: AppFontStyle.labelMedium.copyWith(color: colors.contentMuted)),
                      DynamicCountryFlag(countryName: player.country),
                    ],
                  ),
                  Row(
                    spacing: AppSpacing.sm,
                    children: [
                      Text(player.birthDate, style: AppFontStyle.labelMedium.copyWith(color: colors.contentMuted)),
                      Text('·', style: AppFontStyle.labelMedium.copyWith(color: colors.contentMuted)),
                      Text(
                        '${locale.age} ${player.birthDate.toAgeString()}',
                        style: AppFontStyle.labelMedium.copyWith(color: colors.contentMuted),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
