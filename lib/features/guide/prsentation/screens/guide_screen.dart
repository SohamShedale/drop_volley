import 'package:drop_volley/app/router/navigation_shell_scope.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/guide/prsentation/bloc/guide_bloc.dart';
import 'package:drop_volley/features/guide/prsentation/widgets/guide_list.dart';
import 'package:drop_volley/features/guide/prsentation/widgets/guide_list_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

    return Scaffold(
      appBar: AppBar(
        title: Text(locale.guide, style: AppFontStyle.bodyLarge.copyWith(color: colors.contentPrimary)),
      ),
      body: SafeArea(
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) return;
            NavigationShellScope.of(context).goBranch(0);
          },
          child: Padding(
            padding: EdgeInsets.only(left: AppSpacing.lg, right: AppSpacing.s12),
            child: BlocBuilder<GuideBloc, GuideState>(
              builder: (context, state) {
                if (state is LoadingGuide) {
                  return const GuideListShimmer();
                }

                if (state is FetchedGuide) {
                  return GuideList(guide: state.guide);
                }

                return SizedBox.shrink();
              },
            ),
          ),
        ),
      ),
    );
  }
}
