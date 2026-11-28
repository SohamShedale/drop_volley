import 'dart:async';

import 'package:drop_volley/core/di/injection.dart';
import 'package:drop_volley/core/services/snackbar_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> launchWebPage(BuildContext context, String urlString) async {
  final uri = Uri.parse(urlString);

  try {
    final launched = await launchUrl(uri, mode: LaunchMode.inAppWebView);

    if (!launched && context.mounted) {
      unawaited(getIt<SnackbarService>().showError(context, 'Could not open $urlString'));
    }
  } catch (e) {
    if (context.mounted) {
      unawaited(getIt<SnackbarService>().showError(context, 'Error launching URL: $e'));
    }
  }
}
