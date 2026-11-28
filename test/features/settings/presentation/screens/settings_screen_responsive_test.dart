import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/core/settings/settings_state.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/settings/presentation/screens/contact_us_screen.dart';
import 'package:drop_volley/features/settings/presentation/screens/language_screen.dart';
import 'package:drop_volley/features/settings/presentation/screens/settings_screen.dart';
import 'package:drop_volley/features/settings/presentation/screens/theme_screen.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../mocks/core/mock_snackbar_service.dart';

class MockSettingsCubit extends MockCubit<SettingsState> implements SettingsCubit {}

class MockAuthBloc extends MockBloc<AuthEvent, AuthState> implements AuthBloc {}

void main() {
  late MockSettingsCubit mockSettingsCubit;
  late MockAuthBloc mockAuthBloc;
  late MockSnackbarService mockSnackbarService;

  setUp(() {
    mockSettingsCubit = MockSettingsCubit();
    mockAuthBloc = MockAuthBloc();
    mockSnackbarService = MockSnackbarService();

    if (!getIt.isRegistered<SnackbarService>()) {
      getIt.registerSingleton<SnackbarService>(mockSnackbarService);
    }

    when(
      () => mockSettingsCubit.state,
    ).thenReturn(const SettingsState(themeMode: ThemeMode.system, locale: Locale('en')));
    when(() => mockAuthBloc.state).thenReturn(const AuthInitial());
  });

  tearDown(() async {
    if (getIt.isRegistered<SnackbarService>()) {
      await getIt.unregister<SnackbarService>();
    }
  });

  Widget buildTestWidget({required Size screenSize, required Widget child}) {
    return MediaQuery(
      data: MediaQueryData(size: screenSize),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        child: MultiBlocProvider(
          providers: [
            BlocProvider<SettingsCubit>.value(value: mockSettingsCubit),
            BlocProvider<AuthBloc>.value(value: mockAuthBloc),
          ],
          child: MaterialApp(
            locale: const Locale('en'),
            theme: AppTheme.light(),
            supportedLocales: AppLocale.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: child,
          ),
        ),
      ),
    );
  }

  group('SettingsScreen responsive layout', () {
    testWidgets('renders on phone with phone layout', (tester) async {
      const phoneSize = Size(393, 852);
      tester.view.physicalSize = phoneSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: phoneSize, child: const SettingsScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('PREFERENCES'), findsOneWidget);
      expect(find.text('Themes'), findsOneWidget);
      expect(find.text('Language'), findsOneWidget);
    });

    testWidgets('renders on tablet with unscaled layout', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const SettingsScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('PREFERENCES'), findsOneWidget);
      expect(find.text('Themes'), findsOneWidget);
      expect(find.text('Language'), findsOneWidget);
    });
  });

  group('Settings Sub-screens responsive layout', () {
    testWidgets('LanguageScreen renders on tablet', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const LanguageScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Language'), findsOneWidget);
      expect(find.text('English'), findsOneWidget);
    });

    testWidgets('ThemeScreen renders on tablet', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(buildTestWidget(screenSize: tabletSize, child: const ThemeScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Theme'), findsOneWidget);
      expect(find.text('Light'), findsOneWidget);
      expect(find.text('Dark'), findsOneWidget);
      expect(find.text('System'), findsOneWidget);
    });

    testWidgets('ContactUsScreen renders constrained box on tablet', (tester) async {
      const tabletSize = Size(820, 1180);
      tester.view.physicalSize = tabletSize;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        buildTestWidget(
          screenSize: tabletSize,
          child: const ContactUsScreen(supportEmailAddress: 'support@dropvolley.app'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Contact Us'), findsOneWidget);
      expect(find.text('support@dropvolley.app'), findsOneWidget);
      expect(find.byType(ConstrainedBox), findsWidgets);
    });
  });
}
