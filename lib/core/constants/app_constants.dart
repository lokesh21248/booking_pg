class AppConstants {
  // Supabase
  static const String supabaseUrl = 'https://YOUR_PROJECT.supabase.co';
  static const String supabaseAnonKey = 'YOUR_ANON_KEY';

  // Razorpay
  static const String razorpayKeyId = 'rzp_test_YOUR_KEY_ID';

  // App
  static const String appName = 'NearPG';
  static const String appVersion = '1.0.0';
  static const bool authEnabled = false;

  // Prefs Keys
  static const String prefKeyOnboarded = 'onboarded';
  static const String prefKeyTheme     = 'theme';
  static const String prefKeyToken     = 'auth_token';

  // Cache TTL
  static const int propertyCacheTtl   = 300; // seconds
  static const int propertiesPerPage  = 20;

  // Booking
  static const int minBookingDays = 1;
  static const int maxBookingDays = 30;
  static const int maxGuests      = 10;

  // Validation
  static const int minPasswordLength = 8;
  static const int maxNameLength     = 100;
  static const int maxDescLength     = 5000;
}
