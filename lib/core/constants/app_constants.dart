final class AppConstants {
  const AppConstants._();

  static final String supportEmailAddress = 'dropvolley.app@gmail.com';

  static final String placeholderImage =
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRX6qTlGh05v5CAcxJGH8DmRcQPpmqjkbcs2rjlRPxJNwPnzUKUbqvP0kI&s=10';

  static String youtubeVideoThumbnail(String videoId, {bool isTablet = false}) => isTablet
      ? 'https://img.youtube.com/vi/$videoId/maxresdefault.jpg'
      : 'https://img.youtube.com/vi/$videoId/hqdefault.jpg';

  static String privacyPolicyWebPageUrl = 'https://sites.google.com/view/dropvolley/privacy-policy';

  static String termsOfServiceWebPageUrl = 'https://sites.google.com/view/dropvolley/terms-of-service';

  static String appStoreAppLink = 'https://apps.apple.com/in/app/dropvolley-tennis-scores/id6829404075';

  static String playStoreAppLink = '';
}
