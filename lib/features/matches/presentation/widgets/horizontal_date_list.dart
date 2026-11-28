import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:drop_volley/features/matches/presentation/bloc/date_filter/date_selection_bloc.dart';
import 'package:drop_volley/features/matches/presentation/cubit/live_cubit.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class HorizontalDateList extends StatefulWidget {
  const HorizontalDateList({super.key});

  @override
  State<HorizontalDateList> createState() => _HorizontalDateListState();
}

class _HorizontalDateListState extends State<HorizontalDateList> {
  final ScrollController _scrollController = ScrollController();
  bool get _isTablet => mounted && MediaQuery.sizeOf(context).shortestSide >= 600;
  double get _pillHeight => _isTablet ? AppSpacing.s38.unscaled : AppSpacing.s36;
  double get _itemWidth => _isTablet ? AppSpacing.s90.unscaled : AppSpacing.s80;
  double get _itemSpacing => _isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm;
  double get _horizontalPadding => _isTablet ? AppSpacing.md.unscaled : AppSpacing.md;

  void _scrollToIndex(int index, {bool animate = true}) {
    if (!_scrollController.hasClients) return;

    final viewportWidth = _scrollController.position.hasViewportDimension
        ? _scrollController.position.viewportDimension
        : MediaQuery.sizeOf(context).width;

    final itemOffset = _horizontalPadding + (index * (_itemWidth + _itemSpacing));
    final targetOffset = itemOffset - (viewportWidth / 2) + (_itemWidth / 2);

    final clampedOffset = targetOffset.clamp(0.0, _scrollController.position.maxScrollExtent);

    if (!animate) {
      _scrollController.jumpTo(clampedOffset);
    } else {
      _scrollController.animateTo(
        clampedOffset,
        duration: const Duration(milliseconds: 350),
        curve: Curves.fastOutSlowIn,
      );
    }
  }

  String _getTopLabel(AppLocalizations locale, DateTime date, DateTime today) {
    final differenceInDays = date.difference(today).inDays;

    if (differenceInDays == 0) return locale.today;
    if (differenceInDays == -1) return locale.yesterday;
    if (differenceInDays == 1) return locale.tomorrow;

    return DateFormat.E().format(date).toUpperCase();
  }

  void _centerCurrentSelection({bool animate = true}) {
    if (!mounted || !_scrollController.hasClients) return;

    final state = context.read<DateSelectionBloc>().state;
    final index = state.windowDates.indexWhere((d) => d == state.selectedDate);

    if (index == -1) return;

    _scrollToIndex(index, animate: animate);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _centerCurrentSelection(animate: false);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().dateOnly;
    final colors = context.colors;
    final locale = context.locale;

    return BlocConsumer<DateSelectionBloc, DateSelectionState>(
      listenWhen: (previous, current) => previous.selectedDate != current.selectedDate,
      listener: (context, state) {
        final index = state.windowDates.indexWhere((d) => d == state.selectedDate);

        if (index != -1) {
          WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToIndex(index, animate: true));
        }
      },
      builder: (context, state) {
        final dates = state.windowDates;

        return SizedBox(
          height: _pillHeight,
          child: ListView.separated(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: _horizontalPadding),
            itemCount: dates.length,
            separatorBuilder: (_, _) => SizedBox(width: _itemSpacing),
            itemBuilder: (itemContext, index) {
              final date = dates[index];
              final isSelected = date == state.selectedDate;

              final topLabel = _getTopLabel(locale, date, today);
              final isRelativeLabel = date.difference(today).inDays.abs() <= 1;

              final Color backgroundColor = isSelected ? colors.primary : colors.surfaceDefault;
              final Color textColor = isSelected ? colors.onPrimary : colors.contentMuted;

              return SizedBox(
                width: _itemWidth,
                child: Material(
                  color: backgroundColor,
                  clipBehavior: Clip.antiAlias,
                  shape: const StadiumBorder(),
                  child: InkWell(
                    customBorder: const StadiumBorder(),
                    onTap: () {
                      final liveStatus = context.read<LiveCubit>().state.isLive;
                      if (liveStatus) context.read<LiveCubit>().setLiveStatus(false);

                      context.read<DateSelectionBloc>().add(DateSelected(date));
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: _isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: isRelativeLabel
                              ? Text(
                                  topLabel,
                                  style: AppFontStyle.labelMedium.copyWith(
                                    fontSize: _isTablet ? AppSpacing.s14.unscaled : null,
                                    color: textColor,
                                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                                  ),
                                )
                              : Row(
                                  spacing: _isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      DateFormat.E().format(date),
                                      style: AppFontStyle.labelMedium.copyWith(
                                        fontSize: _isTablet ? AppSpacing.s14.unscaled : null,
                                        color: isSelected ? colors.onPrimary : colors.contentMuted,
                                      ),
                                    ),
                                    Text(
                                      DateFormat.d().format(date),
                                      style: AppFontStyle.labelMedium.copyWith(
                                        fontSize: _isTablet ? AppSpacing.s14.unscaled : null,
                                        color: isSelected ? colors.onPrimary : colors.contentMuted,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
