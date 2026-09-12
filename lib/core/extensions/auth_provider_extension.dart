import 'package:drop_volley/core/constants/app_enums.dart';

extension AuthProviderTypeExtension on AuthProviderType {
  String get displayName {
    if (name.isEmpty) return name;
    return name[0].toUpperCase() + name.substring(1).toLowerCase();
  }
}
