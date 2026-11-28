import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/features/auth/presentation/widgets/auth_provider_button.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  group('AuthProviderButton', () {
    testWidgets('shows default state', (tester) async {
      // Arrange
      await tester.pumpWidget(createButton().pumpApp());

      // Assert
      expect(find.byKey(WidgetKeys.authProviderButton), findsOneWidget);

      expect(find.byKey(WidgetKeys.authProviderIcon), findsOneWidget);

      expect(find.byKey(WidgetKeys.authProviderLabel), findsOneWidget);

      expect(find.text('Continue with Google'), findsOneWidget);

      expect(find.byKey(WidgetKeys.authLoadingIndicator), findsNothing);

      final button = tester.widget<OutlinedButton>(find.byKey(WidgetKeys.authProviderButton));

      expect(button.onPressed, isNotNull);
    });

    testWidgets('shows selected state', (tester) async {
      // Arrange
      await tester.pumpWidget(createButton(isSelected: true).pumpApp());

      // Assert
      expect(find.text('Connecting...'), findsOneWidget);

      expect(find.byKey(WidgetKeys.authLoadingIndicator), findsNothing);

      final button = tester.widget<OutlinedButton>(find.byKey(WidgetKeys.authProviderButton));

      expect(button.onPressed, isNotNull);

      final side = button.style?.side?.resolve({});

      expect(side?.width, 2);
    });

    testWidgets('shows loading state', (tester) async {
      // Arrange
      await tester.pumpWidget(createButton(isSelected: true, isLoading: true).pumpApp());

      // Assert
      expect(find.text('Connecting...'), findsOneWidget);

      expect(find.byKey(WidgetKeys.authLoadingIndicator), findsOneWidget);

      final button = tester.widget<OutlinedButton>(find.byKey(WidgetKeys.authProviderButton));

      expect(button.onPressed, isNull);

      final side = button.style?.side?.resolve({});

      expect(side?.width, 2);
    });

    testWidgets('throws assertion error when loading without selection', (tester) async {
      expect(() => tester.pumpWidget(createButton(isSelected: false, isLoading: true).pumpApp()), throwsAssertionError);
    });
  });
}

Widget createButton({
  bool isSelected = false,
  bool isLoading = false,
  VoidCallback? onPressed,
  String defaultLabel = 'Continue with Google',
  String selectedLabel = 'Connecting...',
}) {
  return AuthProviderButton(
    defaultLabel: defaultLabel,
    selectedLabel: selectedLabel,
    iconPath: 'assets/icons/google.svg',
    isSelected: isSelected,
    isLoading: isLoading,
    onPressed: onPressed ?? () {},
    backgroundColor: Colors.white,
    textColor: Colors.black,
  );
}
