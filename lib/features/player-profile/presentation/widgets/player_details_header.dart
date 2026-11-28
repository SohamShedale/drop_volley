import 'package:cached_network_image/cached_network_image.dart';
import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/age_calculator_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/dynamic_country_flag.dart';
import 'package:drop_volley/features/player-profile/domain/entities/player_profile_entity.dart';
import 'package:material_ui/material_ui.dart';

class PlayerDetailsHeader extends StatelessWidget {
  const PlayerDetailsHeader({super.key, required this.player});

  final PlayerProfileEntity player;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Row(
      spacing: isTablet ? AppSpacing.lg.unscaled : AppSpacing.xxl,
      children: [
        Container(
          width: isTablet ? AppSpacing.s80.unscaled : AppSpacing.s80,
          height: isTablet ? AppSpacing.s80.unscaled : AppSpacing.s80,
          decoration: BoxDecoration(shape: BoxShape.circle, color: colors.surfaceDefault),
          child: ClipOval(
            child: CachedNetworkImage(
              imageUrl: player.profileImage ?? AppConstants.placeholderImage,
              fit: BoxFit.cover,
              errorWidget: (_, _, _) =>
                  Icon(Icons.person, color: colors.contentMuted, size: isTablet ? AppSpacing.xl.unscaled : null),
            ),
          ),
        ),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                player.fullName,
                style: AppFontStyle.heading3.copyWith(
                  color: colors.contentPrimary,
                  fontSize: isTablet ? AppSpacing.s20.unscaled : null,
                ),
              ),

              SizedBox(height: isTablet ? AppSpacing.xs.unscaled : null),

              Row(
                spacing: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
                children: [
                  DynamicCountryFlag(countryName: player.country),
                  Text(
                    player.country,
                    style: AppFontStyle.labelMedium.copyWith(
                      color: colors.contentMuted,
                      fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                    ),
                  ),
                ],
              ),

              SizedBox(height: isTablet ? AppSpacing.xxs.unscaled : null),

              Row(
                spacing: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
                children: [
                  Text(
                    player.birthDate,
                    style: AppFontStyle.labelMedium.copyWith(
                      color: colors.contentMuted,
                      fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                    ),
                  ),
                  Text(
                    '·',
                    style: AppFontStyle.labelMedium.copyWith(
                      color: colors.contentMuted,
                      fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                    ),
                  ),
                  Text(
                    '${locale.age} ${player.birthDate.toAgeString()}',
                    style: AppFontStyle.labelMedium.copyWith(
                      color: colors.contentMuted,
                      fontSize: isTablet ? AppSpacing.s12.unscaled : null,
                    ),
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
