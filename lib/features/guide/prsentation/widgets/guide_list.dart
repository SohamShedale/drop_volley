import 'dart:async';

import 'package:drop_volley/core/constants/app_constants.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/core/services/youtube_launcher_service.dart';
import 'package:drop_volley/core/utils/get_youtube_video_id.dart';
import 'package:drop_volley/features/guide/domain/entities/guide_entity.dart';
import 'package:drop_volley/features/guide/prsentation/widgets/video_widget.dart';
import 'package:flutter/material.dart';

class GuideList extends StatelessWidget {
  const GuideList({super.key, required this.guide});

  final GuideEntity guide;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;

    return SingleChildScrollView(
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: guide.questions.length,
        itemBuilder: (context, index) {
          final question = guide.questions[index];
          final videoUrl = question.youtubeVideoUrl;

          final videoId = videoUrl.isNotEmpty ? getYoutubeVideoId(videoUrl) : null;

          final thumbnailUrl = videoId != null ? AppConstants.youtubeVideoThumbnail(videoId) : null;

          return Container(
            margin: EdgeInsets.only(bottom: AppSpacing.md),
            decoration: BoxDecoration(
              color: colors.surfaceDefault,
              border: Border.all(color: colors.borderSubtle),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: EdgeInsets.symmetric(horizontal: AppSpacing.s12, vertical: AppSpacing.xs),
                childrenPadding: EdgeInsets.fromLTRB(AppSpacing.s12, 0, AppSpacing.s12, AppSpacing.s12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
                collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
                iconColor: colors.primary,
                collapsedIconColor: colors.contentMuted,
                title: Text(
                  question.question,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppFontStyle.bodyMedium.copyWith(color: colors.contentPrimary),
                ),
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      question.explanation,
                      style: AppFontStyle.captionLarge.copyWith(color: colors.contentSecondary),
                      textAlign: TextAlign.justify,
                    ),
                  ),

                  SizedBox(height: AppSpacing.md),

                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(AppSpacing.s12),
                    decoration: BoxDecoration(
                      color: colors.background,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Text(
                      '${locale.example}: ${question.example}',
                      style: AppFontStyle.captionLarge.copyWith(color: colors.contentMuted),
                    ),
                  ),

                  if (thumbnailUrl != null) ...[
                    SizedBox(height: AppSpacing.md),

                    GestureDetector(
                      onTap: () async {
                        final launched = await YouTubeLauncherService.launch(videoUrl);
                        if (!launched && context.mounted) {
                          // TODO: Add text in arb file
                          unawaited(getIt<SnackbarService>().showError(context, 'Could not open YouTube video'));
                        }
                      },
                      child: VideoWidget(thumbnailUrl: thumbnailUrl),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
