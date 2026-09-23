import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fakes/fake_build_context.dart';
import '../../../../helpers/pump_app.dart';
import '../../../../helpers/test_data.dart';
import '../../../../mocks/auth/mock_auth_bloc.dart';
import '../../../../mocks/core/mock_snackbar_service.dart';

void main() {
  late MockAuthBloc authBloc;
  late MockSnackbarService snackbarService;

  Future<void> pumpLoginScreen(WidgetTester tester, AuthBloc authBloc) async {
    await tester.pumpWidget(BlocProvider<AuthBloc>.value(value: authBloc, child: const LoginScreen().pumpApp()));
  }

  setUpAll(() {
    registerFallbackValue(FakeBuildContext());
  });

  setUp(() {
    authBloc = MockAuthBloc();

    snackbarService = MockSnackbarService();

    getIt.registerSingleton<SnackbarService>(snackbarService);

    when(() => authBloc.state).thenReturn(const AuthInitial());

    whenListen(authBloc, const Stream<AuthState>.empty(), initialState: const AuthInitial());
  });

  tearDown(() async {
    await getIt.unregister<SnackbarService>();
  });

  group('LoginScreen', () {
    testWidgets('render login screen correctly', (tester) async {
      // Arrange
      await pumpLoginScreen(tester, authBloc);

      // Assert
      expect(find.byKey(WidgetKeys.loginLogo), findsOneWidget);
      expect(find.byKey(WidgetKeys.authProviders), findsOneWidget);
      expect(find.byKey(WidgetKeys.legalFooter), findsOneWidget);
    });

    testWidgets('dispatches SignInRequested when google button is tapped', (tester) async {
      // Arrange
      await pumpLoginScreen(tester, authBloc);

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

      await pumpLoginScreen(tester, authBloc);

      await tester.pump();

      // Assert
      expect(find.byKey(WidgetKeys.authLoadingIndicator), findsOneWidget);
    });

    testWidgets('shows success snackbar when user is authenticated', (tester) async {
      // Arrange
      when(() => authBloc.state).thenReturn(const AuthInitial());

      whenListen(authBloc, Stream.fromIterable([AuthAuthenticated(TestData.user)]), initialState: const AuthInitial());

      when(() => snackbarService.showSuccess(any(), any())).thenAnswer((_) async {});

      await pumpLoginScreen(tester, authBloc);

      await tester.pump();

      // Assert
      verify(() => snackbarService.showSuccess(any(), any())).called(1);
    });

    testWidgets('shows error snackbar when authentication fails', (tester) async {
      // Arrange
      when(() => authBloc.state).thenReturn(const AuthInitial());

      whenListen(
        authBloc,
        Stream.fromIterable([const AuthFailure(AuthenticationFailure())]),
        initialState: const AuthInitial(),
      );

      when(() => snackbarService.showError(any(), any())).thenAnswer((_) async {});

      await pumpLoginScreen(tester, authBloc);

      await tester.pump();

      // Assert
      verify(() => snackbarService.showError(any(), any())).called(1);
    });
  });
}
