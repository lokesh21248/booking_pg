/// 📋 COPY/PASTE TEMPLATE FOR supabase_config.dart
/// 
/// After you get your credentials from Supabase:
/// 1. Copy the entire content below
/// 2. Replace YOUR_PROJECT_URL and YOUR_ANON_KEY with your actual values
/// 3. Paste into lib/core/supabase_config.dart
/// 4. Save the file

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  /// 🔑 YOUR SUPABASE CREDENTIALS
  /// Get from: https://app.supabase.com → Your Project → Settings → API
  
  /// Your Project URL (from "Project URL" section)
  /// Format: https://xxxxxxxxxxxxx.supabase.co
  static const String supabaseUrl = 'YOUR_PROJECT_URL';

  /// Your Anon Key (from "ANON PUBLIC" section)  
  /// Format: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
  static const String supabaseAnonKey = 'YOUR_ANON_KEY';

  /// Initialize Supabase - Call this in main() before runApp()
  static Future<void> initialize() async {
    try {
      await Supabase.initialize(
        url: supabaseUrl,
        anonKey: supabaseAnonKey,
        authFlowType: AuthFlowType.pkce,
        localStorage: const FlutterSecureStorage(),
        headers: {
          'Content-Type': 'application/json',
          'apikey': supabaseAnonKey,
        },
      );
      if (kDebugMode) {
        print('✅ Supabase initialized successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Supabase initialization error: $e');
      }
      rethrow;
    }
  }

  /// Get Supabase client instance
  static SupabaseClient get supabase => Supabase.instance.client;

  /// Get Auth client instance
  static GoTrueClient get auth => Supabase.instance.client.auth;

  /// Get current authenticated user
  static User? get currentUser => Supabase.instance.client.auth.currentUser;

  /// Get current user ID
  static String? get userId => Supabase.instance.client.auth.currentUser?.id;

  /// Check if user is authenticated
  static bool get isAuthenticated => Supabase.instance.client.auth.currentUser != null;
}

// Global convenience getters
SupabaseClient get supabase => SupabaseConfig.supabase;
GoTrueClient get auth => SupabaseConfig.auth;
