import 'package:url_launcher/url_launcher.dart';

class YouTubeLauncherService {
  YouTubeLauncherService._();

  static Future<bool> launch(String youtubeUrl) async {
    final uri = Uri.tryParse(youtubeUrl.trim());

    if (uri == null || !_isValidYouTubeUrl(uri)) {
      return false;
    }

    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static bool _isValidYouTubeUrl(Uri uri) {
    if (uri.scheme != 'https' && uri.scheme != 'http') {
      return false;
    }

    const allowedHosts = {'youtube.com', 'www.youtube.com', 'm.youtube.com', 'youtu.be', 'www.youtu.be'};

    if (!allowedHosts.contains(uri.host.toLowerCase())) {
      return false;
    }

    if (uri.host.toLowerCase().endsWith('youtu.be')) {
      return uri.pathSegments.isNotEmpty && uri.pathSegments.first.isNotEmpty;
    }

    if (uri.path == '/watch') {
      return uri.queryParameters['v']?.isNotEmpty ?? false;
    }

    if (uri.pathSegments.length >= 2 && {'shorts', 'embed', 'live'}.contains(uri.pathSegments.first)) {
      return uri.pathSegments[1].isNotEmpty;
    }

    return false;
  }
}
