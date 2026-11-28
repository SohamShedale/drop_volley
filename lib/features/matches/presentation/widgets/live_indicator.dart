import 'dart:async';

import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/presentation/bloc/date_filter/date_selection_bloc.dart';
import 'package:drop_volley/features/matches/presentation/cubit/live_cubit.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class LiveIndicator extends StatelessWidget {
  const LiveIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return GestureDetector(
      onTap: () {
        unawaited(HapticFeedback.lightImpact());
        final dateSelectionBloc = context.read<DateSelectionBloc>();
        final isToday = dateSelectionBloc.state.selectedDate == DateTime.now().dateOnly;
        if (!isToday) {
          dateSelectionBloc.add(TodayPressed());
        }

        final liveStatus = context.read<LiveCubit>().state.isLive;
        context.read<LiveCubit>().setLiveStatus(!liveStatus);
      },
      child: BlocBuilder<LiveCubit, LiveState>(
        builder: (context, state) {
          final color = context.read<LiveCubit>().state.isLive
              ? context.colors.statusLive
              : context.colors.contentMuted;
          return Container(
            padding: EdgeInsets.symmetric(
              vertical: isTablet ? AppSpacing.s6.unscaled : AppSpacing.s6,
              horizontal: isTablet ? AppSpacing.s10.unscaled : AppSpacing.s10,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: color),
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Row(
              spacing: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: isTablet ? AppSpacing.s6.unscaled : AppSpacing.s6,
                  height: isTablet ? AppSpacing.s6.unscaled : AppSpacing.s6,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: color),
                ),
                Text(
                  context.locale.live.toUpperCase(),
                  style: AppFontStyle.captionCaps.copyWith(
                    color: color,
                    fontSize: isTablet ? AppSpacing.s10.unscaled : null,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
