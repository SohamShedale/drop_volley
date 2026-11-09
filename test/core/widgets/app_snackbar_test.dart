import 'dart:async';

import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:drop_volley/core/widgets/app_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/pump_app.dart';

void main() {
  group('AppSnackbar', () {
    testWidgets('positions snackbar consistently below top padding without double safe area', (tester) async {
      const topPadding = 59.0; // Typical iPhone Dynamic Island inset
      const testMessage = 'Operation successful';

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(
            size: Size(393, 852),
            padding: EdgeInsets.only(top: topPadding),
          ),
          child: Builder(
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
          ),
        ).pumpApp(),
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
    });
  });
}
