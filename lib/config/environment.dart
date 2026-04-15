class Environment {
  // ⚠️ IMPORTANT: Get these from your Supabase Dashboard:
  // 1. Go to https://app.supabase.com
  // 2. Settings > API
  
  /// Your Supabase Project URL
  static const String supabaseUrl = 'https://YOUR_PROJECT_ID.supabase.co';

  /// Your Supabase Anon Key (Public Key)
  static const String supabaseAnonKey = 'YOUR_ANON_KEY_HERE';

  /// API timeout in seconds
  static const int apiTimeout = 30;

  /// Enable debug logs
  static const bool debugMode = true;
}

