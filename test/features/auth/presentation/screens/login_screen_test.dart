import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/pump_app.dart';
import '../../../../mocks/auth/mock_auth_bloc.dart';

void main() {
  late MockAuthBloc authBloc;

  setUp(() {
    authBloc = MockAuthBloc();

    when(() => authBloc.state).thenReturn(const AuthInitial());

    whenListen(authBloc, const Stream<AuthState>.empty(), initialState: const AuthInitial());
  });

  group('LoginScreen', () {
    testWidgets('render login screen correctly', (tester) async {
      // Arrange
      await tester.pumpWidget(BlocProvider<AuthBloc>.value(value: authBloc, child: const LoginScreen().pumpApp()));

      // Assert
      expect(find.byKey(WidgetKeys.loginLogo), findsOneWidget);
      expect(find.byKey(WidgetKeys.authProviders), findsOneWidget);
      expect(find.byKey(WidgetKeys.legalFooter), findsOneWidget);
    });

    testWidgets('dispatches SignInRequested when google button is tapped', (tester) async {
      // Arrange
      await tester.pumpWidget(BlocProvider<AuthBloc>.value(value: authBloc, child: const LoginScreen().pumpApp()));

      // Act
      await tester.tap(find.byKey(WidgetKeys.googleSignInButton));
      await tester.pump();

      // Assert
      verify(() => authBloc.add(const SignInRequested(AuthProviderType.google))).called(1);
    });

    testWidgets('shows loading UI for google sign in', (tester) async {
      // Arrange
      when(() => authBloc.state).thenReturn(const AuthInitial());

      whenListen(
        authBloc,
        Stream.fromIterable([const AuthLoading(AuthProviderType.google)]),
        initialState: const AuthInitial(),
      );

      await tester.pumpWidget(BlocProvider<AuthBloc>.value(value: authBloc, child: const LoginScreen().pumpApp()));

      await tester.pump();

      // Assert
      expect(find.byKey(WidgetKeys.authLoadingIndicator), findsOneWidget);
    });
  });
}
