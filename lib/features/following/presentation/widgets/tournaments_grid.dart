import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/widgets/app_button.dart';
import 'package:drop_volley/core/widgets/not_found.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';
import 'package:flutter/material.dart';

class TournamentsGrid extends StatelessWidget {
  const TournamentsGrid({super.key, required this._scrollController, required this.tours});

  final ScrollController _scrollController;
  final List<TournamentEntity> tours;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    // TODO: Fix this logic to show only when search result not found
    if (tours.isEmpty) {
      return Expanded(
        child: NotFound(iconData: AppIcons.searchOff, title: locale.noResultsFound, message: locale.noTourFound),
      );
    }

    return Expanded(
      child: GridView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.82,
          crossAxisSpacing: AppSpacing.s12,
          mainAxisSpacing: AppSpacing.s12,
        ),
        itemCount: tours.length,
        itemBuilder: (context, index) {
          final tour = tours[index];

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
                  Text(tour.tournamentName, style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary)),
                  SizedBox(height: AppSpacing.xs),

                  Text(tour.eventType, style: AppFontStyle.captionMedium.copyWith(color: colors.contentMuted)),
                  SizedBox(height: AppSpacing.xs),

                  if (tour.tournamentSurface.isNotEmpty)
                    Text(
                      'Surface - ${tour.tournamentSurface}',
                      style: AppFontStyle.captionMedium.copyWith(color: colors.contentMuted),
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
    );
  }
}
