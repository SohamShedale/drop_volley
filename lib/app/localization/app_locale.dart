import 'package:drop_volley/app/localization/app_language.dart';
import 'package:material_ui/material_ui.dart';

final class AppLocale {
  AppLocale._();

  static const english = Locale('en');
  static const spanish = Locale('es');
  static const french = Locale('fr');
  static const italian = Locale('it');

  static const supportedLocales = [english, spanish, french, italian];

  static const List<AppLanguage> supportedLanguages = [
    AppLanguage(code: 'en', name: 'English', nativeName: 'English'),
    AppLanguage(code: 'es', name: 'Spanish', nativeName: 'Español'),
    AppLanguage(code: 'fr', name: 'French', nativeName: 'Français'),
    AppLanguage(code: 'it', name: 'Italian', nativeName: 'Italiano'),
  ];

  static AppLanguage getLanguageByCode(String code) {
    return supportedLanguages.firstWhere((lang) => lang.code == code, orElse: () => supportedLanguages.first);
  }
}
