/// Centralized route paths of each mobile screen of the app
final class AppRoutes {
  AppRoutes._();

  static const splash = '/';
  static const login = '/login';

  static const matches = '/matches';
  static const matcheDetails = ':tournamentName';

  static const rankings = '/rankings';
  static const following = '/following';
  static const guide = '/guide';

  static const settings = '/settings';
  static const theme = '/settings/theme';
  static const language = '/settings/language';
  static const contactUs = '/settings/contact-us';
}
