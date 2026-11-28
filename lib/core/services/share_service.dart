import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

abstract final class ShareService {
  static Future<ShareResult> shareApp({required BuildContext context, required String message, String? subject}) {
    final box = context.findRenderObject() as RenderBox?;

    final origin = box != null ? (box.localToGlobal(Offset.zero) & box.size) : Rect.zero;

    final params = ShareParams(text: message, subject: subject, sharePositionOrigin: origin);

    return SharePlus.instance.share(params);
  }
}
