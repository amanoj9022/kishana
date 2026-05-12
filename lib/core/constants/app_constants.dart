class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Kishana';
  static const String appTagline = 'AI-Powered Agriculture Assistant';
  static const String appVersion = '1.0.0';

  // API Keys (use environment variables in production)
  static const String geminiApiKey = 'AIzaSyBEWItn2zUjIaJ9PG1PA61a8SyTTCS3LFU';
  static const String openAiApiKey = 'YOUR_OPENAI_API_KEY';
  static const String weatherApiKey = 'YOUR_WEATHER_API_KEY';
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';

  // API Endpoints
  static const String weatherBaseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String geminiBaseUrl = 'https://generativelanguage.googleapis.com/v1beta';

  // Hive Boxes
  static const String userBox = 'user_box';
  static const String settingsBox = 'settings_box';
  static const String cacheBox = 'cache_box';
  static const String scanHistoryBox = 'scan_history_box';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String scansCollection = 'scans';
  static const String productsCollection = 'products';
  static const String alertsCollection = 'alerts';
  static const String ordersCollection = 'orders';
  static const String reviewsCollection = 'reviews';

  // Animation Durations
  static const Duration animFast = Duration(milliseconds: 200);
  static const Duration animNormal = Duration(milliseconds: 350);
  static const Duration animSlow = Duration(milliseconds: 500);
  static const Duration animVerySlow = Duration(milliseconds: 800);

  // Sizes
  static const double borderRadiusSm = 8.0;
  static const double borderRadiusMd = 12.0;
  static const double borderRadiusLg = 16.0;
  static const double borderRadiusXl = 20.0;
  static const double borderRadiusXxl = 28.0;

  static const double paddingSm = 8.0;
  static const double paddingMd = 16.0;
  static const double paddingLg = 24.0;
  static const double paddingXl = 32.0;

  // Disease Categories
  static const List<String> cropCategories = [
    'Rice',
    'Wheat',
    'Corn',
    'Tomato',
    'Potato',
    'Cotton',
    'Sugarcane',
    'Soybean',
    'Mango',
    'Grape',
  ];

  // Languages
  static const Map<String, String> supportedLanguages = {
    'en': 'English',
    'hi': 'हिन्दी',
    'kn': 'ಕನ್ನಡ',
    'te': 'తెలుగు',
    'ta': 'தமிழ்',
    'mr': 'मराठी',
    'gu': 'ગુજરાતી',
    'pa': 'ਪੰਜਾਬੀ',
    'bn': 'বাংলা',
  };
}
