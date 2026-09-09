import 'package:drop_volley/core/constants/app_enums.dart';

extension AuthProviderExtension on AuthProvider {
  String get displayName {
    if (name.isEmpty) return name;
    return name[0].toUpperCase() + name.substring(1).toLowerCase();
  }
}
