class AppConstants {
  AppConstants._();

  static const String appName = 'نعمه';
  
  /// Base URL للـ API من الباك اند
  /// الـ URL: https://neama1.runasp.net
  /// جميع الـ Endpoints تبدأ بـ /Api
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://neama1.runasp.net',
  );
  
  static const Duration splashDuration = Duration(seconds: 2);
  static const int otpLength = 4;

  /// Default Cairo coordinates used when location is unavailable.
  static const double defaultLatitude = 30.0444;
  static const double defaultLongitude = 31.2357;

  static String basketIdForEmail(String email) =>
      'basket_${email.toLowerCase().trim()}';
}
