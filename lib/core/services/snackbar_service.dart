import 'package:flutter/widgets.dart';

abstract interface class SnackbarService {
  Future<void> showSuccess(BuildContext context, String message);

  Future<void> showError(BuildContext context, String message);
}
