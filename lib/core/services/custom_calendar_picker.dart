import 'package:drop_volley/core/design_system/app_radius.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/localization_extension.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class CustomCalendarPicker extends StatefulWidget {
  const CustomCalendarPicker({super.key, required this.initialDate, required this.firstDate, required this.lastDate});

  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  static Future<DateTime?> show({
    required BuildContext context,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
  }) {
    return showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (_) => CustomCalendarPicker(initialDate: initialDate, firstDate: firstDate, lastDate: lastDate),
    );
  }

  @override
  State<CustomCalendarPicker> createState() => _CustomCalendarPickerState();
}

class _CustomCalendarPickerState extends State<CustomCalendarPicker> {
  late DateTime _selectedDate;
  late DateTime _displayedMonth;
  late PageController _monthPageController;

  DateTime _dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

  DateTime _monthOnly(DateTime date) => DateTime(date.year, date.month);

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool _isInRange(DateTime date) {
    final day = _dateOnly(date);

    return !day.isBefore(_dateOnly(widget.firstDate)) && !day.isAfter(_dateOnly(widget.lastDate));
  }

  // Calculate page indexes relative to the first allowed month.
  int _monthIndex(DateTime date) {
    return (date.year - widget.firstDate.year) * 12 + date.month - widget.firstDate.month;
  }

  DateTime _monthFromIndex(int index) {
    return DateTime(widget.firstDate.year, widget.firstDate.month + index);
  }

  int get _totalMonths {
    return (widget.lastDate.year - widget.firstDate.year) * 12 + widget.lastDate.month - widget.firstDate.month + 1;
  }

  @override
  void initState() {
    super.initState();

    // Keep the initial date inside the configured date range.
    final initialDate = _dateOnly(widget.initialDate);
    final firstDate = _dateOnly(widget.firstDate);
    final lastDate = _dateOnly(widget.lastDate);

    if (initialDate.isBefore(firstDate)) {
      _selectedDate = firstDate;
    } else if (initialDate.isAfter(lastDate)) {
      _selectedDate = lastDate;
    } else {
      _selectedDate = initialDate;
    }

    _displayedMonth = _monthOnly(_selectedDate);

    _monthPageController = PageController(initialPage: _monthIndex(_displayedMonth));
  }

  @override
  void dispose() {
    _monthPageController.dispose();
    super.dispose();
  }

  void _changeMonth(int offset) {
    final nextMonth = DateTime(_displayedMonth.year, _displayedMonth.month + offset);

    final firstAllowedMonth = _monthOnly(widget.firstDate);
    final lastAllowedMonth = _monthOnly(widget.lastDate);

    if (nextMonth.isBefore(firstAllowedMonth) || nextMonth.isAfter(lastAllowedMonth)) {
      return;
    }

    setState(() {
      _displayedMonth = nextMonth;
    });

    // Animate the calendar grid, just like a finger swipe.
    _monthPageController.animateToPage(
      _monthIndex(nextMonth),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
    );
  }

  void _selectToday() {
    final today = _dateOnly(DateTime.now());

    if (!_isInRange(today)) return;

    setState(() {
      _selectedDate = today;
      _displayedMonth = _monthOnly(today);
    });

    // Keep the calendar page synchronized with the selected date.
    _monthPageController.jumpToPage(_monthIndex(today));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale;
    final media = MediaQuery.of(context);
    final isTablet = media.size.shortestSide >= 600;

    const weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    final monthStart = _monthOnly(_displayedMonth);
    final firstAllowedMonth = _monthOnly(widget.firstDate);
    final lastAllowedMonth = _monthOnly(widget.lastDate);

    final canGoPrevious = monthStart.isAfter(firstAllowedMonth);
    final canGoNext = monthStart.isBefore(lastAllowedMonth);

    final bottomInset = media.padding.bottom;

    return Align(
      alignment: Alignment.bottomCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: isTablet ? 420 : double.infinity, maxHeight: media.size.height * 0.85),
        child: Material(
          color: colors.surfaceDefault,
          clipBehavior: Clip.antiAlias,
          borderRadius: BorderRadius.vertical(top: Radius.circular(isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg)),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg,
              isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm,
              isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg,
              (isTablet ? AppSpacing.lg.unscaled : AppSpacing.lg) + bottomInset,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Sheet handle.
                Container(
                  width: isTablet ? AppSpacing.s36.unscaled : AppSpacing.s36,
                  height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.xxs,
                  decoration: BoxDecoration(
                    color: colors.borderDefault,
                    borderRadius: BorderRadius.circular(isTablet ? AppSpacing.xs.unscaled : AppSpacing.xxs),
                  ),
                ),

                SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),

                // Selected date and close button.
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            locale.selectDate.toUpperCase(),
                            style: TextStyle(
                              color: colors.contentMuted,
                              fontSize: isTablet ? AppSpacing.s12.unscaled : AppSpacing.sm,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: isTablet ? AppSpacing.xs.unscaled : AppSpacing.sm),
                          Text(
                            DateFormat('EEE, d MMM yyyy').format(_selectedDate),
                            style: TextStyle(
                              color: colors.contentPrimary,
                              fontSize: isTablet ? AppSpacing.s18.unscaled : AppSpacing.md,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: locale.close,
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        Icons.close_rounded,
                        color: colors.contentSecondary,
                        size: isTablet ? AppSpacing.lg.unscaled : null,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),

                // Month navigation.
                Row(
                  children: [
                    IconButton(
                      onPressed: canGoPrevious ? () => _changeMonth(-1) : null,
                      icon: Icon(Icons.chevron_left_rounded, size: isTablet ? AppSpacing.lg.unscaled : null),
                      color: colors.contentPrimary,
                      disabledColor: colors.contentMuted,
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          DateFormat('MMMM yyyy').format(_displayedMonth),
                          style: TextStyle(
                            color: colors.contentPrimary,
                            fontSize: isTablet ? AppSpacing.md.unscaled : AppSpacing.md,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: canGoNext ? () => _changeMonth(1) : null,
                      icon: Icon(Icons.chevron_right_rounded, size: isTablet ? AppSpacing.lg.unscaled : null),
                      color: colors.contentPrimary,
                      disabledColor: colors.contentMuted,
                    ),
                  ],
                ),

                SizedBox(height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),

                // Weekday headings.
                Row(
                  children: [
                    for (final day in weekdays)
                      Expanded(
                        child: Center(
                          child: Text(
                            day,
                            style: TextStyle(
                              color: colors.contentMuted,
                              fontWeight: FontWeight.w600,
                              fontSize: isTablet ? AppSpacing.s12.unscaled : AppSpacing.sm,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),

                SizedBox(height: isTablet ? AppSpacing.sm.unscaled : AppSpacing.sm),

                // Swipeable calendar. PageView follows the finger
                // and animates between months when the swipe ends.
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cellWidth = constraints.maxWidth / 7;
                    final leadingDays = DateTime(_displayedMonth.year, _displayedMonth.month).weekday - 1;
                    final daysInMonth = DateUtils.getDaysInMonth(_displayedMonth.year, _displayedMonth.month);
                    final rowCount = (leadingDays + daysInMonth + 6) ~/ 7;
                    final calendarHeight = cellWidth * rowCount;

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      height: calendarHeight,
                      child: PageView.builder(
                        controller: _monthPageController,
                        itemCount: _totalMonths,
                        onPageChanged: (pageIndex) {
                          final month = _monthFromIndex(pageIndex);
                          if (month.year != _displayedMonth.year || month.month != _displayedMonth.month) {
                            setState(() {
                              _displayedMonth = month;
                            });
                          }
                        },
                        itemBuilder: (context, pageIndex) {
                          final month = _monthFromIndex(pageIndex);

                          final leadingDays = DateTime(month.year, month.month).weekday - 1;

                          final daysInMonth = DateUtils.getDaysInMonth(month.year, month.month);

                          final totalCells = ((leadingDays + daysInMonth + 6) ~/ 7) * 7;

                          return GridView.builder(
                            padding: EdgeInsets.zero,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: totalCells,
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 7,
                              childAspectRatio: 1,
                            ),
                            itemBuilder: (context, index) {
                              final dayNumber = index - leadingDays + 1;

                              if (dayNumber < 1 || dayNumber > daysInMonth) {
                                return const SizedBox.shrink();
                              }

                              final date = DateTime(month.year, month.month, dayNumber);

                              final isSelected = _isSameDay(date, _selectedDate);
                              final isToday = _isSameDay(date, DateTime.now());
                              final isEnabled = _isInRange(date);

                              // Day-cell UI.
                              return Padding(
                                padding: EdgeInsets.all(isTablet ? AppSpacing.xs.unscaled : AppSpacing.xxs),
                                child: Material(
                                  color: isSelected ? colors.primary : Colors.transparent,
                                  shape: const CircleBorder(),
                                  child: InkWell(
                                    customBorder: const CircleBorder(),
                                    onTap: isEnabled
                                        ? () {
                                            setState(() {
                                              _selectedDate = date;
                                            });
                                          }
                                        : null,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: isToday && !isSelected ? Border.all(color: colors.primary) : null,
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        '$dayNumber',
                                        style: TextStyle(
                                          color: !isEnabled
                                              ? colors.contentMuted
                                              : isSelected
                                              ? colors.onPrimary
                                              : colors.contentPrimary,
                                          fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                                          fontWeight: isSelected || isToday ? FontWeight.w700 : FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    );
                  },
                ),

                SizedBox(height: isTablet ? AppSpacing.md.unscaled : AppSpacing.lg),

                // Today and Confirm buttons.
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _selectToday,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colors.contentPrimary,
                          side: BorderSide(color: colors.borderDefault),
                          padding: EdgeInsets.symmetric(vertical: isTablet ? AppSpacing.s12.unscaled : AppSpacing.sm),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                          ),
                        ),
                        child: Text(
                          locale.today,
                          style: TextStyle(
                            fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: isTablet ? AppSpacing.md.unscaled : AppSpacing.sm),
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          Navigator.pop(context, _selectedDate);
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.primary,
                          foregroundColor: colors.onPrimary,
                          padding: EdgeInsets.symmetric(vertical: isTablet ? AppSpacing.s12.unscaled : AppSpacing.sm),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(isTablet ? AppSpacing.sm.unscaled : AppRadius.md),
                          ),
                        ),
                        child: Text(
                          locale.confirmDate,
                          style: TextStyle(
                            fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
