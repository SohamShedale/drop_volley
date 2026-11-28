import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/core/constants/widget_keys.dart';
import 'package:drop_volley/core/settings/settings_state.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../test/helpers/test_data.dart';
import '../../test/mocks/auth/mock_auth_bloc.dart';
import '../../test/mocks/auth/mock_settings_cubit.dart';
import '../../test/mocks/auth/mock_splash_bloc.dart';
import '../helpers/pump_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late MockSplashBloc splashBloc;
  late MockAuthBloc authBloc;
  late MockSettingsCubit settingsCubit;

  setUp(() {
    splashBloc = MockSplashBloc();
    authBloc = MockAuthBloc();
    settingsCubit = MockSettingsCubit();

    when(() => authBloc.state).thenReturn(const AuthInitial());
    when(() => splashBloc.state).thenReturn(const SplashComplete());
    when(() => settingsCubit.state).thenReturn(const SettingsState(themeMode: ThemeMode.dark, locale: Locale('en')));

    whenListen(authBloc, const Stream<AuthState>.empty(), initialState: const AuthInitial());
    whenListen(splashBloc, const Stream<SplashState>.empty(), initialState: const SplashComplete());
    whenListen(
      settingsCubit,
      const Stream<SettingsState>.empty(),
      initialState: const SettingsState(themeMode: ThemeMode.dark, locale: Locale('en')),
    );
  });

  group('Authentication Flow', () {
    testWidgets('shows login screen when user is unauthenticated', (tester) async {
      await pumpApp(tester, authBloc: authBloc, splashBloc: splashBloc, settingsCubit: settingsCubit);

      expect(find.byKey(WidgetKeys.loginLogo), findsOneWidget);
    });

    testWidgets('redirect authenticated user to matches screen', (tester) async {
      // Arrange
      when(() => authBloc.state).thenReturn(AuthAuthenticated(TestData.user));

      whenListen(
        authBloc,
        Stream<AuthState>.value(AuthAuthenticated(TestData.user)),
        initialState: AuthAuthenticated(TestData.user),
      );

      await pumpApp(tester, authBloc: authBloc, splashBloc: splashBloc, settingsCubit: settingsCubit);

      // Assert
      expect(find.text('Matches'), findsNWidgets(2));
    });
  });
}
