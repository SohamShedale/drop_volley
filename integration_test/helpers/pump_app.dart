import 'package:drop_volley/app/app.dart';
import 'package:drop_volley/app/router/app_router.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> pumpApp(
  WidgetTester tester, {
  required AuthBloc authBloc,
  required SplashBloc splashBloc,
  required SettingsCubit settingsCubit,
}) async {
  await tester.pumpWidget(
    App(
      authBloc: authBloc,
      settingsCubit: settingsCubit,
      router: AppRouter.createRouter(authBloc: authBloc, splashBloc: splashBloc),
    ),
  );

  await tester.pumpAndSettle();
}
