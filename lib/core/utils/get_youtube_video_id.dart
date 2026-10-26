String? getYoutubeVideoId(String url) {
  final uri = Uri.tryParse(url);
  if (uri == null) return null;

  if (uri.host == 'youtu.be' || uri.host == 'www.youtu.be') {
    return uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
  }

  if (uri.host == 'youtube.com' || uri.host == 'www.youtube.com' || uri.host == 'm.youtube.com') {
    if (uri.path == '/watch') {
      return uri.queryParameters['v'];
    }

    if (uri.pathSegments.isNotEmpty &&
        (uri.pathSegments.first == 'embed' || uri.pathSegments.first == 'shorts' || uri.pathSegments.first == 'live')) {
      return uri.pathSegments.length > 1 ? uri.pathSegments[1] : null;
    }
  }

  return null;
}
