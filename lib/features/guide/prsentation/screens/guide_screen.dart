import 'package:drop_volley/app/router/navigation_shell_scope.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_icon_size.dart';
import 'package:drop_volley/core/design_system/app_icons.dart';
import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/guide/prsentation/bloc/guide_bloc.dart';
import 'package:drop_volley/features/guide/prsentation/widgets/guide_list.dart';
import 'package:drop_volley/features/guide/prsentation/widgets/guide_list_shimmer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class GuideScreen extends StatefulWidget {
  const GuideScreen({super.key});

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  @override
  void initState() {
    super.initState();
    final guideBloc = context.read<GuideBloc>();
    if (guideBloc.state is! FetchedGuide) {
      guideBloc.add(FetchTennisGuide());
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          locale.guide,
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
          child: Column(
            children: [
              const _GuideEnglishOnlyNotice(),
              Expanded(
                child: BlocBuilder<GuideBloc, GuideState>(
                  builder: (context, state) {
                    if (state is LoadingGuide) {
                      return const GuideListShimmer();
                    }

                    if (state is FetchedGuide) {
                      return GuideList(guideState: state);
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GuideEnglishOnlyNotice extends StatelessWidget {
  const _GuideEnglishOnlyNotice();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
        0,
        isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
        isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
          border: Border.all(color: colors.primary.withValues(alpha: 0.2), width: AppSpacing.xxs.unscaled),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? AppSpacing.md.unscaled : AppSpacing.s12,
            vertical: isTablet ? AppSpacing.s10.unscaled : AppSpacing.s10,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(AppIcons.language, size: isTablet ? AppSpacing.s20.unscaled : AppIconSize.md, color: colors.primary),
              SizedBox(width: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
              Expanded(
                child: Text(
                  context.locale.guideEnglishOnlyNotice,
                  style: AppFontStyle.captionLarge.copyWith(
                    color: colors.contentSecondary,
                    fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
