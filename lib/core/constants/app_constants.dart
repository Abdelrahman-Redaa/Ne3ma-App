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
}
