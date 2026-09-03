import 'package:flutter/widgets.dart';

class AppLanguage {
  const AppLanguage({required this.code, required this.name, required this.nativeName});

  final String code;
  final String name;
  final String nativeName;

  Locale get locale => Locale(code);
}
