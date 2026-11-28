import 'package:drop_volley/core/design_system/app_font_style.dart';
import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/extensions/theme_extension.dart';
import 'package:material_ui/material_ui.dart';

class AppToggleTabs<T> extends StatelessWidget {
  const AppToggleTabs({
    super.key,
    required this.items,
    required this.value,
    required this.onChanged,
    required this.labelBuilder,
    this.width,
    this.height,
  });

  final List<T> items;
  final T value;
  final ValueChanged<T> onChanged;
  final String Function(T item) labelBuilder;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final selectedIndex = items.indexOf(value);
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    // Scale width automatically based on item count if not explicitly provided
    final containerHeight = height ?? (isTablet ? AppSpacing.s40.unscaled : AppSpacing.s40);
    final defaultItemWidth = isTablet ? AppSpacing.s90.unscaled : AppSpacing.s80;
    final containerWidth = width ?? (defaultItemWidth * items.length);

    return Container(
      width: containerWidth,
      height: containerHeight,
      padding: EdgeInsets.all(isTablet ? AppSpacing.xs.unscaled : AppSpacing.xs),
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
                left: selectedIndex >= 0 ? selectedIndex * tabWidth : 0,
                top: 0,
                bottom: 0,
                width: tabWidth,
                child: Container(
                  decoration: ShapeDecoration(color: colors.primary, shape: const StadiumBorder()),
                ),
              ),

              Row(
                children: items.map((item) {
                  final isSelected = item == value;

                  return Expanded(
                    child: InkWell(
                      customBorder: const StadiumBorder(),
                      onTap: () => onChanged(item),
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: AppFontStyle.labelLarge.copyWith(
                            color: isSelected ? colors.onPrimary : colors.contentMuted,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                            fontSize: isTablet ? AppSpacing.s14.unscaled : null,
                          ),
                          child: Text(labelBuilder(item)),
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
