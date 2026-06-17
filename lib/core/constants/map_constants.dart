class MapConstants {
  MapConstants._();

  /// Cairo default — used when location permission is denied.
  static const double defaultLatitude = 30.0444;
  static const double defaultLongitude = 31.2357;
  static const double defaultZoom = 15;

  /// Pass at build time:
  /// flutter run --dart-define=GOOGLE_MAPS_API_KEY=your_key_here
  static const String googleMapsApiKey = String.fromEnvironment(
    'GOOGLE_MAPS_API_KEY',
    defaultValue: 'YOUR_GOOGLE_MAPS_API_KEY',
  );
}
