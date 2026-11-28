import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/constants/remote_config_keys.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/services/remote_config_service.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/auth/presentation/screens/login_screen.dart';
import 'package:drop_volley/features/auth/presentation/widgets/reviewer_sign_in_bottom_sheet.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fakes/fake_build_context.dart';
import '../../../../helpers/pump_app.dart';
import '../../../../helpers/test_data.dart';
import '../../../../mocks/auth/mock_auth_bloc.dart';
import '../../../../mocks/core/mock_remote_config_service.dart';
import '../../../../mocks/core/mock_snackbar_service.dart';

void main() {
  late MockAuthBloc authBloc;
  late MockSnackbarService snackbarService;
  late MockRemoteConfigService remoteConfigService;

  Future<void> pumpLoginScreen(
    WidgetTester tester,
    AuthBloc authBloc, {
    RemoteConfigService? remoteConfigService,
  }) async {
    tester.view.physicalSize = const Size(800, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      BlocProvider<AuthBloc>.value(
        value: authBloc,
        child: LoginScreen(remoteConfigService: remoteConfigService).pumpApp(),
      ),
    );
  }

  setUpAll(() {
    registerFallbackValue(FakeBuildContext());
  });

  setUp(() {
    authBloc = MockAuthBloc();
    snackbarService = MockSnackbarService();
    remoteConfigService = MockRemoteConfigService();

    getIt.registerSingleton<SnackbarService>(snackbarService);

    when(() => authBloc.state).thenReturn(const AuthInitial());
    whenListen(authBloc, const Stream<AuthState>.empty(), initialState: const AuthInitial());

    when(() => remoteConfigService.getBool(RemoteConfigKeys.reviewerAccessEnabled)).thenReturn(false);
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
      expect(find.byKey(WidgetKeys.reviewerAccessButton), findsNothing);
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

    testWidgets('shows error snackbar with specific message when failure contains descriptive message', (tester) async {
      // Arrange
      const customError = 'The supplied auth credential is incorrect, malformed or has expired.';
      when(() => authBloc.state).thenReturn(const AuthInitial());

      whenListen(
        authBloc,
        Stream.fromIterable([const AuthFailure(InvalidCredentialFailure(message: customError))]),
        initialState: const AuthInitial(),
      );

      when(() => snackbarService.showError(any(), customError)).thenAnswer((_) async {});

      await pumpLoginScreen(tester, authBloc);

      await tester.pump();

      // Assert
      verify(() => snackbarService.showError(any(), customError)).called(1);
    });

    testWidgets('does not show reviewer access button when reviewerAccessEnabled is false', (tester) async {
      // Arrange
      when(() => remoteConfigService.getBool(RemoteConfigKeys.reviewerAccessEnabled)).thenReturn(false);

      await pumpLoginScreen(tester, authBloc, remoteConfigService: remoteConfigService);

      // Assert
      expect(find.byKey(WidgetKeys.reviewerAccessButton), findsNothing);
    });

    testWidgets('shows reviewer access button when reviewerAccessEnabled is true', (tester) async {
      // Arrange
      when(() => remoteConfigService.getBool(RemoteConfigKeys.reviewerAccessEnabled)).thenReturn(true);

      await pumpLoginScreen(tester, authBloc, remoteConfigService: remoteConfigService);

      // Assert
      expect(find.byKey(WidgetKeys.reviewerAccessButton), findsOneWidget);
    });

    testWidgets('opens reviewer bottom sheet when reviewer access button is tapped', (tester) async {
      // Arrange
      when(() => remoteConfigService.getBool(RemoteConfigKeys.reviewerAccessEnabled)).thenReturn(true);

      await pumpLoginScreen(tester, authBloc, remoteConfigService: remoteConfigService);

      // Act
      await tester.tap(find.byKey(WidgetKeys.reviewerAccessButton));
      await tester.pumpAndSettle();

      // Assert
      expect(find.byKey(WidgetKeys.reviewerBottomSheet), findsOneWidget);
      expect(find.byKey(WidgetKeys.reviewerEmailField), findsOneWidget);
      expect(find.byKey(WidgetKeys.reviewerPasswordField), findsOneWidget);
      expect(find.byKey(WidgetKeys.reviewerSubmitButton), findsOneWidget);
    });

    testWidgets('submits SignInWithEmailRequested when reviewer form is submitted with valid credentials', (
      tester,
    ) async {
      // Arrange
      when(() => remoteConfigService.getBool(RemoteConfigKeys.reviewerAccessEnabled)).thenReturn(true);

      await pumpLoginScreen(tester, authBloc, remoteConfigService: remoteConfigService);

      await tester.tap(find.byKey(WidgetKeys.reviewerAccessButton));
      await tester.pumpAndSettle();

      // Act
      await tester.enterText(find.byKey(WidgetKeys.reviewerEmailField), 'reviewer@dropvolley.app');
      await tester.enterText(find.byKey(WidgetKeys.reviewerPasswordField), 'ValidPassword123!');
      await tester.tap(find.byKey(WidgetKeys.reviewerSubmitButton));
      await tester.pump();

      // Assert
      verify(
        () => authBloc.add(
          const SignInWithEmailRequested(email: 'reviewer@dropvolley.app', password: 'ValidPassword123!'),
        ),
      ).called(1);
    });

    testWidgets('constrains LoginScreen and ReviewerSignInBottomSheet to max 420dp on tablet', (tester) async {
      when(() => remoteConfigService.getBool(RemoteConfigKeys.reviewerAccessEnabled)).thenReturn(true);

      tester.view.physicalSize = const Size(820, 1180);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(820, 1180)),
          child: ScreenUtilInit(
            designSize: const Size(393, 852),
            minTextAdapt: true,
            splitScreenMode: true,
            child: MaterialApp(
              locale: const Locale('en'),
              theme: AppTheme.light(),
              supportedLocales: AppLocale.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: BlocProvider<AuthBloc>.value(
                value: authBloc,
                child: LoginScreen(remoteConfigService: remoteConfigService),
              ),
            ),
          ),
        ),
      );

      // Verify LoginScreen content is wrapped in 420.0 ConstrainedBox on tablet
      final loginConstrainedBox = find.byWidgetPredicate((w) => w is ConstrainedBox && w.constraints.maxWidth == 420.0);
      expect(loginConstrainedBox, findsOneWidget);

      // Open reviewer bottom sheet
      await tester.tap(find.byKey(WidgetKeys.reviewerAccessButton));
      await tester.pumpAndSettle();

      // Verify ReviewerSignInBottomSheet is wrapped in 420.0 ConstrainedBox on tablet
      final sheetConstrainedBox = find.descendant(
        of: find.byType(ReviewerSignInBottomSheet),
        matching: find.byWidgetPredicate((w) => w is ConstrainedBox && w.constraints.maxWidth == 420.0),
      );
      expect(sheetConstrainedBox, findsOneWidget);
    });
  });
}
