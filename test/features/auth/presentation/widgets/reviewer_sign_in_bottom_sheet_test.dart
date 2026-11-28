import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/auth/presentation/widgets/reviewer_sign_in_bottom_sheet.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/pump_app.dart';
import '../../../../helpers/test_data.dart';
import '../../../../mocks/auth/mock_auth_bloc.dart';

void main() {
  late MockAuthBloc authBloc;

  setUpAll(() {
    registerFallbackValue(const SignOutRequested());
  });

  setUp(() {
    authBloc = MockAuthBloc();
    when(() => authBloc.state).thenReturn(const AuthInitial());
    whenListen(authBloc, const Stream<AuthState>.empty(), initialState: const AuthInitial());
  });

  Widget createBottomSheet({AuthBloc? bloc}) {
    return BlocProvider<AuthBloc>.value(
      value: bloc ?? authBloc,
      child: const Scaffold(body: ReviewerSignInBottomSheet()),
    );
  }

  group('ReviewerSignInBottomSheet', () {
    testWidgets('renders all initial fields and controls', (tester) async {
      await tester.pumpWidget(createBottomSheet().pumpApp());

      expect(find.byKey(WidgetKeys.reviewerBottomSheet), findsOneWidget);
      expect(find.byKey(WidgetKeys.reviewerEmailField), findsOneWidget);
      expect(find.byKey(WidgetKeys.reviewerPasswordField), findsOneWidget);
      expect(find.byKey(WidgetKeys.reviewerSubmitButton), findsOneWidget);
    });

    testWidgets('shows validation error when email is empty', (tester) async {
      await tester.pumpWidget(createBottomSheet().pumpApp());

      await tester.tap(find.byKey(WidgetKeys.reviewerSubmitButton));
      await tester.pump();

      expect(find.text('Email is required.'), findsOneWidget);
      verifyNever(() => authBloc.add(any()));
    });

    testWidgets('shows validation error when email is invalid format', (tester) async {
      await tester.pumpWidget(createBottomSheet().pumpApp());

      await tester.enterText(find.byKey(WidgetKeys.reviewerEmailField), 'invalid-email');
      await tester.enterText(find.byKey(WidgetKeys.reviewerPasswordField), 'ValidPassword123!');
      await tester.tap(find.byKey(WidgetKeys.reviewerSubmitButton));
      await tester.pump();

      expect(find.text('Please enter a valid email address.'), findsOneWidget);
      verifyNever(() => authBloc.add(any()));
    });

    testWidgets('shows validation error when password is empty', (tester) async {
      await tester.pumpWidget(createBottomSheet().pumpApp());

      await tester.enterText(find.byKey(WidgetKeys.reviewerEmailField), 'reviewer@dropvolley.app');
      await tester.tap(find.byKey(WidgetKeys.reviewerSubmitButton));
      await tester.pump();

      expect(find.text('Password is required.'), findsOneWidget);
      verifyNever(() => authBloc.add(any()));
    });

    testWidgets('toggles password visibility when eye icon is tapped', (tester) async {
      await tester.pumpWidget(createBottomSheet().pumpApp());

      final initialField = tester.widget<TextField>(
        find.descendant(of: find.byKey(WidgetKeys.reviewerPasswordField), matching: find.byType(TextField)),
      );
      expect(initialField.obscureText, isTrue);

      await tester.tap(find.byIcon(Icons.visibility_outlined));
      await tester.pump();

      final visibleField = tester.widget<TextField>(
        find.descendant(of: find.byKey(WidgetKeys.reviewerPasswordField), matching: find.byType(TextField)),
      );
      expect(visibleField.obscureText, isFalse);
    });

    testWidgets('dispatches SignInWithEmailRequested when form is valid and submitted', (tester) async {
      await tester.pumpWidget(createBottomSheet().pumpApp());

      await tester.enterText(find.byKey(WidgetKeys.reviewerEmailField), 'reviewer@dropvolley.app');
      await tester.enterText(find.byKey(WidgetKeys.reviewerPasswordField), 'ValidPassword123!');
      await tester.tap(find.byKey(WidgetKeys.reviewerSubmitButton));
      await tester.pump();

      verify(
        () => authBloc.add(
          const SignInWithEmailRequested(email: 'reviewer@dropvolley.app', password: 'ValidPassword123!'),
        ),
      ).called(1);
    });

    testWidgets('shows loading indicator on submit button when loading email auth', (tester) async {
      when(() => authBloc.state).thenReturn(const AuthLoading(AuthProviderType.email));
      whenListen(
        authBloc,
        Stream.fromIterable([const AuthLoading(AuthProviderType.email)]),
        initialState: const AuthLoading(AuthProviderType.email),
      );

      await tester.pumpWidget(createBottomSheet().pumpApp());

      expect(find.byKey(WidgetKeys.authLoadingIndicator), findsOneWidget);
    });

    testWidgets('pops dialog when state becomes AuthAuthenticated', (tester) async {
      final authStreamController = StreamController<AuthState>.broadcast();
      addTearDown(authStreamController.close);

      when(() => authBloc.state).thenReturn(const AuthInitial());
      whenListen(authBloc, authStreamController.stream, initialState: const AuthInitial());

      await tester.pumpWidget(
        Builder(
          builder: (context) {
            return ElevatedButton(
              onPressed: () {
                unawaited(ReviewerSignInBottomSheet.show(context: context, authBloc: authBloc));
              },
              child: const Text('Open'),
            );
          },
        ).pumpApp(),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.byKey(WidgetKeys.reviewerBottomSheet), findsOneWidget);

      authStreamController.add(AuthAuthenticated(TestData.user));
      await tester.pumpAndSettle();

      expect(find.byKey(WidgetKeys.reviewerBottomSheet), findsNothing);
    });
  });
}
