import 'package:drop_volley/app/localization/app_locale.dart';
import 'package:drop_volley/app/theme/app_theme.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

extension PumpApp on Widget {
  Widget pumpApp({
    Locale locale = const Locale('en'),
    ThemeMode themeMode = ThemeMode.light,
    EdgeInsets padding = EdgeInsets.zero,
    Size size = const Size(393, 852),
  }) {
    return MediaQuery(
      data: MediaQueryData(size: size, padding: padding),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        child: MaterialApp(
          locale: locale,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: themeMode,
          supportedLocales: AppLocale.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: this,
        ),
      ),
    );
  }
}
