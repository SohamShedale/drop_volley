abstract final class RemoteConfigKeys {
  static const String apiKey = 'tennis_api_key';
  static const String reviewerAccessEnabled = 'reviewer_access_enabled';

  static const Map<String, dynamic> defaults = {
    'minRequiredVersion': '1.0.0',
    'maintenanceMode': false,
    'enableAppleSignIn': true,
    'matchMaxDurationMinutes': 60,
    reviewerAccessEnabled: false,
  };
}
