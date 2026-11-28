import 'dart:async';

import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/widgets/app_snackbar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  group('AppSnackbar', () {
    testWidgets('positions snackbar consistently below top padding without double safe area', (tester) async {
      const topPadding = 59.0; // Typical iPhone Dynamic Island inset
      const testMessage = 'Operation successful';

      await tester.pumpWidget(
        Builder(
          builder: (context) {
            return Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () {
                    unawaited(const AppSnackbar().showSuccess(context, testMessage));
                  },
                  child: const Text('Show'),
                ),
              ),
            );
          },
        ).pumpApp(padding: const EdgeInsets.only(top: topPadding)),
      );

      await tester.tap(find.text('Show'));
      await tester.pump();

      expect(find.text(testMessage), findsOneWidget);

      final positionedWidget = tester.widget<Positioned>(
        find.descendant(of: find.byType(Overlay), matching: find.byType(Positioned)),
      );

      expect(positionedWidget.top, topPadding + AppSpacing.sm);
      expect(positionedWidget.left, AppSpacing.md);
      expect(positionedWidget.right, AppSpacing.md);

      final safeAreaWidget = tester.widget<SafeArea>(
        find.descendant(of: find.byWidget(positionedWidget), matching: find.byType(SafeArea)),
      );

      expect(safeAreaWidget.top, isFalse);
      expect(safeAreaWidget.bottom, isFalse);

      await tester.pump(const Duration(seconds: 6));
    });

    testWidgets('shows error snackbar with correct message', (tester) async {
      const testErrorMessage = 'An error occurred';

      await tester.pumpWidget(
        Builder(
          builder: (context) {
            return Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () {
                    unawaited(const AppSnackbar().showError(context, testErrorMessage));
                  },
                  child: const Text('Show Error'),
                ),
              ),
            );
          },
        ).pumpApp(),
      );

      await tester.tap(find.text('Show Error'));
      await tester.pump();

      expect(find.text(testErrorMessage), findsOneWidget);

      await tester.pump(const Duration(seconds: 6));
    });

    testWidgets('positions and constrains snackbar horizontally on tablet', (tester) async {
      const topPadding = 24.0;
      const testMessage = 'Tablet operation successful';
      const tabletSize = Size(820, 1180);

      await tester.pumpWidget(
        Builder(
          builder: (context) {
            return Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () {
                    unawaited(const AppSnackbar().showSuccess(context, testMessage));
                  },
                  child: const Text('Show Tablet'),
                ),
              ),
            );
          },
        ).pumpApp(
          size: tabletSize,
          padding: const EdgeInsets.only(top: topPadding),
        ),
      );

      await tester.tap(find.text('Show Tablet'));
      await tester.pump();

      expect(find.text(testMessage), findsOneWidget);

      final positionedWidget = tester.widget<Positioned>(
        find.descendant(of: find.byType(Overlay), matching: find.byType(Positioned)),
      );

      expect(positionedWidget.top, topPadding + AppSpacing.md.unscaled);
      expect(positionedWidget.left, 0);
      expect(positionedWidget.right, 0);

      expect(find.byType(ConstrainedBox), findsWidgets);

      await tester.pump(const Duration(seconds: 6));
    });
  });
}
