import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/router/app_router.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/settings/settings_cubit.dart';
import 'package:drop_volley/core/settings/settings_state.dart';
import 'package:drop_volley/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:drop_volley/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class App extends StatelessWidget {
  const App({super.key, this.authBloc, this.settingsCubit, this.router});

  final AuthBloc? authBloc;
  final SettingsCubit? settingsCubit;
  final GoRouter? router;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SettingsCubit>(create: (_) => settingsCubit ?? getIt<SettingsCubit>()),
        BlocProvider<AuthBloc>(create: (_) => authBloc ?? getIt<AuthBloc>()),
      ],
      child: ScreenUtilInit(
        designSize: Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, settingsState) {
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              title: 'Drop Volley',
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              themeMode: settingsState.themeMode,
              routerConfig:
                  router ??
                  AppRouter.createRouter(authBloc: authBloc ?? getIt<AuthBloc>(), splashBloc: getIt<SplashBloc>()),
              locale: settingsState.locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocale.supportedLocales,
            );
          },
        ),
      ),
    );
  }
}
