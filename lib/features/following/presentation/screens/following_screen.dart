import 'package:drop_volley/app/router/navigation_shell_scope.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/capitalize_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:drop_volley/core/widgets/app_search_field.dart';
import 'package:drop_volley/core/widgets/app_toggle_tabs.dart';
import 'package:drop_volley/core/widgets/dynamic_country_flag.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FollowingScreen extends StatefulWidget {
  const FollowingScreen({super.key});

  @override
  State<FollowingScreen> createState() => _FollowingScreenState();
}

class _FollowingScreenState extends State<FollowingScreen> {
  late final ScrollController _scrollController;
  late final TextEditingController _textEditingController;

  @override
  void initState() {
    super.initState();
    final followingBloc = context.read<FollowingBloc>();
    if (followingBloc.state is! FetchedPlayers) {
      followingBloc.add(const GetAllPlayers());
    }
    _scrollController = ScrollController();
    _textEditingController = TextEditingController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    return Scaffold(
      appBar: AppBar(
        title: Text(locale.following, style: AppFontStyle.bodyLarge.copyWith(color: colors.contentPrimary)),
      ),
      body: SafeArea(
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) return;
            NavigationShellScope.of(context).goBranch(0);
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: BlocBuilder<FollowingBloc, FollowingState>(
              builder: (context, state) {
                return Column(
                  spacing: AppSpacing.lg,
                  children: [
                    AppToggleTabs(
                      items: FollowingType.values,
                      value: state.selectedFollowingType,
                      onChanged: (newType) {
                        if (newType == FollowingType.players) {
                          context.read<FollowingBloc>().add(const GetAllPlayers());
                        } else {
                          context.read<FollowingBloc>().add(const GetAllTours());
                        }
                      },
                      labelBuilder: (item) => item.name[0].toUpperCase() + item.name.substring(1),
                    ),

                    AppSearchField(
                      controller: _textEditingController,
                      label: (state.selectedFollowingType) == FollowingType.tours
                          ? locale.searchTournaments
                          : locale.searchPlayers,
                    ),

                    if (state is FetchedPlayers)
                      Expanded(
                        child: GridView.builder(
                          controller: _scrollController,
                          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.82,
                            crossAxisSpacing: AppSpacing.s12,
                            mainAxisSpacing: AppSpacing.s12,
                          ),
                          itemCount: state.players.length,
                          itemBuilder: (context, index) {
                            final player = state.players[index];

                            return RepaintBoundary(
                              child: Container(
                                padding: EdgeInsets.all(AppSpacing.s12),
                                decoration: BoxDecoration(
                                  color: colors.surfaceDefault,
                                  border: Border.all(color: colors.borderSubtle, width: 2),
                                  borderRadius: BorderRadius.circular(AppRadius.lg),
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      width: AppSpacing.xxl,
                                      height: AppSpacing.xxl,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: colors.surfaceElevated,
                                        border: Border.all(color: colors.borderSubtle, width: 1.5),
                                      ),
                                      child: Text(player.playerName.initials()),
                                    ),

                                    SizedBox(height: AppSpacing.xs),

                                    SizedBox(
                                      height: AppSpacing.s40,
                                      child: Center(
                                        child: Text(
                                          player.playerName,
                                          textAlign: TextAlign.center,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
                                        ),
                                      ),
                                    ),

                                    SizedBox(height: AppSpacing.xs),

                                    if (!player.country.toLowerCase().contains('world'))
                                      Row(
                                        spacing: AppSpacing.sm,
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          DynamicCountryFlag(countryName: player.country),
                                          Flexible(
                                            child: Text(
                                              player.country,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: AppFontStyle.captionMedium.copyWith(
                                                color: colors.contentSecondary,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                    const Spacer(),

                                    SizedBox(
                                      width: double.infinity,
                                      child: AppButton(
                                        onTap: () {},
                                        text: locale.follow,
                                        backgroundColor: colors.primary,
                                        textStyle: AppFontStyle.labelSmall.copyWith(color: colors.onPrimary),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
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
