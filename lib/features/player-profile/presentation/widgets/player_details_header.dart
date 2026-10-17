import 'package:cached_network_image/cached_network_image.dart';
import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/age_calculator_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/dynamic_country_flag.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_profile_entity.dart';
import 'package:flutter/material.dart';

class PlayerDetailsHeader extends StatelessWidget {
  const PlayerDetailsHeader({super.key, required this.player});

  final PlayerProfileEntity player;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    return Row(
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

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(player.fullName, style: AppFontStyle.heading3.copyWith(color: colors.contentPrimary)),

              Row(
                spacing: AppSpacing.sm,
                children: [
                  DynamicCountryFlag(countryName: player.country),
                  Text(player.country, style: AppFontStyle.labelMedium.copyWith(color: colors.contentMuted)),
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
        ),
      ],
    );
  }
}
