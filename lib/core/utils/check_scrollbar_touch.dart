import 'dart:async';

import 'package:drop_volley/core/design_system/app_spacing.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

void checkScrollbarTouch(PointerDownEvent event, BuildContext context) {
  final double scrollbarHitWidth = AppSpacing.s28;

  final screenWidth = MediaQuery.sizeOf(context).width;

  if (event.position.dx >= screenWidth - scrollbarHitWidth) {
    unawaited(HapticFeedback.vibrate());
  }
}
