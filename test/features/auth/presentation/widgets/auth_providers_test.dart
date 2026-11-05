import 'package:drop_volley/features/auth/presentation/widgets/auth_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  group('AuthProviders', () {
    testWidgets('shows all provider buttons when apple is enabled', (tester) async {
      // Arrange
      await tester.pumpWidget(createProviders().pumpApp());

      // Assert
      expect(find.text('OR'), findsOneWidget);

      expect(find.byKey(const Key('apple')), findsOneWidget);

      expect(find.byKey(const Key('google')), findsOneWidget);

      expect(find.byKey(const Key('facebook')), findsOneWidget);
    });

    testWidgets('hides apple button when apple sign in is disabled', (tester) async {
      // Arrange
      await tester.pumpWidget(createProviders(showApple: false).pumpApp());

      // Assert
      expect(find.byKey(const Key('apple')), findsNothing);

      expect(find.byKey(const Key('google')), findsOneWidget);

      expect(find.byKey(const Key('facebook')), findsOneWidget);
    });

    testWidgets('shows reviewer button when provided', (tester) async {
      // Arrange
      await tester.pumpWidget(createProviders(reviewerButton: const Text('Reviewer', key: Key('reviewer'))).pumpApp());

      // Assert
      expect(find.byKey(const Key('reviewer')), findsOneWidget);
    });

    testWidgets('does not show reviewer button when null', (tester) async {
      // Arrange
      await tester.pumpWidget(createProviders(reviewerButton: null).pumpApp());

      // Assert
      expect(find.byKey(const Key('reviewer')), findsNothing);
    });
  });
}

Widget createProviders({bool showApple = true, Widget? reviewerButton}) {
  return AuthProviders(
    dividerLabel: 'OR',
    dividerStyle: const TextStyle(),
    dividerColor: Colors.grey,
    showApple: showApple,
    appleButton: const Text('Apple', key: Key('apple')),
    googleButton: const Text('Google', key: Key('google')),
    facebookButton: const Text('Facebook', key: Key('facebook')),
    reviewerButton: reviewerButton,
  );
}
