import 'dart:async';

import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/guide_category_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/core/services/youtube_launcher_service.dart';
import 'package:drop_volley/core/utils/get_youtube_video_id.dart';
import 'package:drop_volley/features/guide/prsentation/bloc/guide_bloc.dart';
import 'package:drop_volley/features/guide/prsentation/widgets/guide_filters_widget.dart';
import 'package:drop_volley/features/guide/prsentation/widgets/video_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class GuideList extends StatelessWidget {
  const GuideList({super.key, required this.guideState});
  final FetchedGuide guideState;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;
    final selectedCategory = guideState.selectedCategory;
    final questions = guideState.filteredQuestions;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.sm),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
              children: [
                GuideFiltersWidget(
                  label: locale.all,
                  isApplied: selectedCategory == null,
                  onTap: () {
                    context.read<GuideBloc>().add(const FilterGuideByCategory(category: null));
                  },
                ),
                ...GuideCategory.values.map((category) {
                  return GuideFiltersWidget(
                    label: category.displayName,
                    isApplied: selectedCategory == category,
                    onTap: () {
                      context.read<GuideBloc>().add(FilterGuideByCategory(category: category));
                    },
                  );
                }),
              ],
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
              right: isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
              top: isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
            ),
            child: ListView.builder(
              itemCount: questions.length,
              itemBuilder: (context, index) {
                final question = questions[index];
                final videoUrl = question.youtubeVideoUrl;

                final videoId = videoUrl.isNotEmpty ? getYoutubeVideoId(videoUrl) : null;

                final thumbnailUrl = videoId != null
                    ? AppConstants.youtubeVideoThumbnail(videoId, isTablet: isTablet)
                    : null;

                return Container(
                  margin: EdgeInsets.only(bottom: isTablet ? AppSpacing.s12.unscaled : AppSpacing.md),
                  decoration: BoxDecoration(
                    color: colors.surfaceDefault,
                    border: Border.all(color: colors.borderSubtle, width: AppSpacing.xxs.unscaled),
                    borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                  ),
                  child: Theme(
                    data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      tilePadding: EdgeInsets.symmetric(
                        horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
                        vertical: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs,
                      ),
                      childrenPadding: EdgeInsets.fromLTRB(
                        isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
                        0,
                        isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
                        isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                      ),
                      collapsedShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                      ),
                      iconColor: colors.primary,
                      collapsedIconColor: colors.contentMuted,
                      title: Text(
                        question.question,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: AppFontStyle.bodyMedium.copyWith(
                          color: colors.contentPrimary,
                          fontSize: isTablet ? AppSpacing.md.unscaled : null,
                        ),
                      ),
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            question.explanation,
                            style: AppFontStyle.captionLarge.copyWith(
                              color: colors.contentSecondary,
                              fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ),

                        SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),

                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(isTablet ? AppSpacing.s12.unscaled : AppSpacing.s12),
                          decoration: BoxDecoration(
                            color: colors.background,
                            borderRadius: BorderRadius.circular(isTablet ? AppSpacing.xs.unscaled : AppRadius.sm),
                          ),
                          child: Text(
                            '${locale.example}: ${question.example}',
                            style: AppFontStyle.captionLarge.copyWith(
                              color: colors.contentMuted,
                              fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                            ),
                          ),
                        ),

                        if (thumbnailUrl != null) ...[
                          SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.md),

                          VideoWidget(
                            thumbnailUrl: thumbnailUrl,
                            onTap: () async {
                              final launched = await YouTubeLauncherService.launch(videoUrl);
                              if (!launched && context.mounted) {
                                unawaited(getIt<SnackbarService>().showError(context, locale.youtubeLaunchError));
                              }
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
