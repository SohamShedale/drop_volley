import 'dart:async';

import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/core/services/custom_calendar_picker.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget buildTestApp({required Size screenSize, required Widget child}) {
    return MediaQuery(
      data: MediaQueryData(size: screenSize),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        child: MaterialApp(
          locale: const Locale('en'),
          theme: AppTheme.dark(),
          supportedLocales: AppLocale.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: child,
        ),
      ),
    );
  }

  group('CustomCalendarPicker', () {
    testWidgets('renders correctly on phone and returns selected date on confirm', (tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      DateTime? pickedDate;

      await tester.pumpWidget(
        buildTestApp(
          screenSize: const Size(393, 852),
          child: Scaffold(
            body: Builder(
              builder: (context) {
                return ElevatedButton(
                  onPressed: () async {
                    pickedDate = await CustomCalendarPicker.show(
                      context: context,
                      initialDate: DateTime(2026, 11, 15),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2035),
                    );
                  },
                  child: const Text('Open Calendar'),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Calendar'));
      await tester.pumpAndSettle();

      expect(find.byType(CustomCalendarPicker), findsOneWidget);
      expect(find.text('November 2026'), findsOneWidget);
      expect(find.text('Today'), findsOneWidget);
      expect(find.text('Confirm date'), findsOneWidget);

      // Tap Confirm date
      await tester.tap(find.text('Confirm date'));
      await tester.pumpAndSettle();

      expect(find.byType(CustomCalendarPicker), findsNothing);
      expect(pickedDate, equals(DateTime(2026, 11, 15)));
    });

    testWidgets('responsive behavior on tablet constraints width and eliminates dead space', (tester) async {
      tester.view.physicalSize = const Size(820, 1180);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestApp(
          screenSize: const Size(820, 1180),
          child: Scaffold(
            body: Builder(
              builder: (context) {
                return ElevatedButton(
                  onPressed: () {
                    unawaited(
                      CustomCalendarPicker.show(
                        context: context,
                        initialDate: DateTime(2026, 11, 15),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2035),
                      ),
                    );
                  },
                  child: const Text('Open Calendar'),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Calendar'));
      await tester.pumpAndSettle();

      // Check constrained box width is capped to 420 on tablet
      final constrainedBoxFinder = find.descendant(
        of: find.byType(CustomCalendarPicker),
        matching: find.byType(ConstrainedBox),
      );
      expect(constrainedBoxFinder, findsWidgets);

      final box = tester.widget<ConstrainedBox>(constrainedBoxFinder.first);
      expect(box.constraints.maxWidth, equals(420.0));

      // Buttons are rendered and visible
      final todayButton = find.text('Today');
      final confirmButton = find.text('Confirm date');
      expect(todayButton, findsOneWidget);
      expect(confirmButton, findsOneWidget);

      // Verify PageView animated container height is calculated from cellWidth * rowCount
      // November 2026 starts on Sunday (day 7), leadingDays = 6, 30 days => (6 + 30 + 6) ~/ 7 = 6 rows.
      // Available width = 420 - 2 * 24 (AppSpacing.lg.unscaled) = 372.
      // cellWidth = 372 / 7 = 53.14.
      // calendarHeight = 53.14 * 6 = 318.86.
      // Previously, this SizedBox was 517.4px, creating > 190px of blank void!
      final animatedContainers = tester.widgetList<AnimatedContainer>(
        find.descendant(of: find.byType(CustomCalendarPicker), matching: find.byType(AnimatedContainer)),
      );
      final calendarContainer = animatedContainers.firstWhere((c) => c.constraints?.maxHeight != null);
      final height = calendarContainer.constraints!.maxHeight;
      expect(height, lessThan(350.0));
      expect(height, greaterThan(250.0));
    });

    testWidgets('tapping month navigation updates displayed month', (tester) async {
      tester.view.physicalSize = const Size(820, 1180);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestApp(
          screenSize: const Size(820, 1180),
          child: Scaffold(
            body: Builder(
              builder: (context) {
                return ElevatedButton(
                  onPressed: () {
                    unawaited(
                      CustomCalendarPicker.show(
                        context: context,
                        initialDate: DateTime(2026, 11, 15),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2035),
                      ),
                    );
                  },
                  child: const Text('Open Calendar'),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Calendar'));
      await tester.pumpAndSettle();

      expect(find.text('November 2026'), findsOneWidget);

      // Tap next month chevron
      await tester.tap(find.byIcon(Icons.chevron_right_rounded));
      await tester.pumpAndSettle();

      expect(find.text('December 2026'), findsOneWidget);

      // Tap previous month chevron
      await tester.tap(find.byIcon(Icons.chevron_left_rounded));
      await tester.pumpAndSettle();

      expect(find.text('November 2026'), findsOneWidget);
    });
  });
}
