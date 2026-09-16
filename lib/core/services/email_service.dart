import 'package:url_launcher/url_launcher.dart';

abstract final class EmailService {
  static Future<bool> sendEmail({required String recipient, String? subject, String? body}) async {
    final emailUri = Uri(
      scheme: 'mailto',
      path: recipient,
      query: _encodeQueryParameters({
        if (subject != null && subject.isNotEmpty) 'subject': subject,
        if (body != null && body.isNotEmpty) 'body': body,
      }),
    );

    try {
      final launched = await launchUrl(emailUri, mode: LaunchMode.externalApplication);
      return launched;
    } catch (e) {
      return false;
    }
  }

  static String? _encodeQueryParameters(Map<String, String> params) {
    if (params.isEmpty) return null;
    return params.entries.map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}').join('&');
  }
}
