import 'package:drop_volley/core/constants/app_enums.dart';

extension GuideCategoryX on GuideCategory {
  String get displayName {
    if (name.isEmpty) return '';
    return name[0].toUpperCase() + name.substring(1);
  }
}
