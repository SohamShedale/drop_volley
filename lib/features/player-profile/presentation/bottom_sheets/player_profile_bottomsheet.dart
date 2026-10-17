import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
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
    final colors = context.colors;
    final locale = context.locale;

    return BlocBuilder<PlayerProfileDetailsBloc, PlayerProfileDetailsState>(
      builder: (context, state) {
        return switch (state) {
          PlayerProfileDetailsInitial() || LoadingPlayerDetails() => const Placeholder(),

          FetchedPlayerDetails() => Placeholder(),

          FetchedDetailsFailure() => Placeholder(),
        };
      },
    );
  }
}
