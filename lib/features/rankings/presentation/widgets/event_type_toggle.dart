import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';

class EventTypeToggle extends StatelessWidget {
  const EventTypeToggle({super.key, required this.value, required this.onChanged});

  final EventType value;
  final ValueChanged<EventType> onChanged;

  static final double _containerHeight = AppSpacing.s40;
  static final double _toggleWidth = AppSpacing.s80 + AppSpacing.s80;
  static final double _padding = AppSpacing.xs;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final items = EventType.values;
    final selectedIndex = items.indexOf(value);

    return Container(
      width: _toggleWidth,
      height: _containerHeight,
      padding: EdgeInsets.all(_padding),
      decoration: ShapeDecoration(
        color: colors.surfaceDefault,
        shape: StadiumBorder(side: BorderSide(color: colors.borderSubtle)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tabWidth = constraints.maxWidth / items.length;

          return Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOutCubic,
                left: selectedIndex * tabWidth,
                top: 0,
                bottom: 0,
                width: tabWidth,
                child: Container(
                  decoration: ShapeDecoration(color: colors.primary, shape: const StadiumBorder()),
                ),
              ),

              Row(
                children: items.map((type) {
                  final isSelected = type == value;

                  return Expanded(
                    child: InkWell(
                      customBorder: const StadiumBorder(),
                      onTap: () => onChanged(type),
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: AppFontStyle.labelLarge.copyWith(
                            color: isSelected ? colors.onPrimary : colors.contentMuted,
                            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                          ),
                          child: Text(type.name.toUpperCase()),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}
