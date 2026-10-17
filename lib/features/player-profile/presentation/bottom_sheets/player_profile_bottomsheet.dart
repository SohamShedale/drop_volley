import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/failure_locale_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/player-profile/presentation/bloc/player_profile_details_bloc.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/player_profile_shimmer.dart';
import 'package:drop_volley/features/player-profile/presentation/widgets/profile_details.dart';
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
    final locale = context.locale;
    final colors = context.colors;

    return BlocBuilder<PlayerProfileDetailsBloc, PlayerProfileDetailsState>(
      builder: (context, state) {
        return switch (state) {
          PlayerProfileDetailsInitial() || LoadingPlayerDetails() => const PlayerProfileShimmer(),

          FetchedPlayerDetails() => ProfileDetails(player: state.playerDetails),

          FetchedDetailsFailure() => Center(
            child: Column(
              spacing: AppSpacing.s20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(AppIcons.errorOutline, color: colors.statusError, size: AppSpacing.xxl),
                Text(
                  state.failure.localized(locale),
                  style: AppFontStyle.labelLarge.copyWith(color: colors.contentMuted),
                ),
              ],
            ),
          ),
        };
      },
    );
  }
}
