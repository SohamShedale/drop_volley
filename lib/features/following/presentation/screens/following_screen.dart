import 'dart:async';

import 'package:drop_volley/app/router/navigation_shell_scope.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/failure_locale_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/core/widgets/app_search_field.dart';
import 'package:drop_volley/core/widgets/app_toggle_tabs.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:drop_volley/features/following/presentation/widgets/grid_shimmer.dart';
import 'package:drop_volley/features/following/presentation/widgets/players_grid.dart';
import 'package:drop_volley/features/following/presentation/widgets/tournaments_grid.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class FollowingScreen extends StatefulWidget {
  const FollowingScreen({super.key});

  @override
  State<FollowingScreen> createState() => _FollowingScreenState();
}

class _FollowingScreenState extends State<FollowingScreen> {
  late final ScrollController _scrollController;
  late final TextEditingController _searchTourController;
  late final TextEditingController _searchPlayerController;
  late final FollowingBloc followingBloc;

  @override
  void initState() {
    super.initState();
    followingBloc = context.read<FollowingBloc>();
    if (followingBloc.state.selectedFollowingType == FollowingType.players) {
      if (followingBloc.state is! FetchedPlayers) {
        followingBloc.add(const GetAllPlayers());
      }
    } else {
      if (followingBloc.state is! FetchedTours) {
        followingBloc.add(const GetAllTours());
      }
    }

    _scrollController = ScrollController();
    _searchTourController = TextEditingController();
    _searchPlayerController = TextEditingController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchTourController.dispose();
    _searchPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          locale.following,
          style: AppFontStyle.bodyLarge.copyWith(
            color: colors.contentPrimary,
            fontSize: isTablet ? AppSpacing.s18.unscaled : null,
          ),
        ),
      ),
      body: SafeArea(
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) return;
            NavigationShellScope.of(context).goBranch(0);
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),
            child: BlocConsumer<FollowingBloc, FollowingState>(
              listener: (context, state) {
                if (state is FetchingError) {
                  unawaited(getIt<SnackbarService>().showError(context, state.failure.localized(locale)));
                }
              },
              builder: (context, state) {
                final isFollowingTypeTour = state.selectedFollowingType == FollowingType.tours;
                final isSearching = isFollowingTypeTour
                    ? _searchTourController.text.trim().isNotEmpty
                    : _searchPlayerController.text.trim().isNotEmpty;
                final isPlayersTab = state.selectedFollowingType == FollowingType.players;

                return Column(
                  spacing: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg,
                  children: [
                    AppToggleTabs(
                      items: FollowingType.values,
                      value: state.selectedFollowingType,
                      onChanged: (newType) {
                        followingBloc.add(ChangeFollowingType(newType));
                      },
                      labelBuilder: (item) => item.name[0].toUpperCase() + item.name.substring(1),
                    ),

                    AppSearchField(
                      controller: isFollowingTypeTour ? _searchTourController : _searchPlayerController,
                      label: isFollowingTypeTour ? locale.searchTournaments : locale.searchPlayers,
                      onChanged: (value) {
                        followingBloc.add(isFollowingTypeTour ? SearchTour(query: value) : SearchPlayer(query: value));
                      },
                    ),

                    if (isPlayersTab && state is! FetchedPlayers && state is! FetchingError)
                      GridShimmer(scrollController: _scrollController),

                    if (!isPlayersTab && state is! FetchedTours && state is! FetchingError)
                      GridShimmer(scrollController: _scrollController),

                    if (state is FetchedPlayers && isPlayersTab)
                      PlayersGrid(
                        scrollController: _scrollController,
                        players: state.players,
                        isSearching: isSearching,
                      ),

                    if (state is FetchedTours && !isPlayersTab)
                      TournamentsGrid(
                        scrollController: _scrollController,
                        tours: state.tours,
                        tourImagePaths: state.tourImagePaths,
                        tourImageUrls: state.tourImageUrls,
                        isSearching: isSearching,
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
