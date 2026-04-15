import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  // Replace these with your actual Supabase URL and Anon Key
  // Get them from: https://app.supabase.com/project/[your-project]/settings/api
  static const String supabaseUrl = 'https://YOUR_PROJECT_ID.supabase.co';
  static const String supabaseAnonKey = 'YOUR_ANON_KEY';

  /// Initialize Supabase
  static Future<void> initialize() async {
    try {
      await Supabase.initialize(
        url: supabaseUrl,
        anonKey: supabaseAnonKey,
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

  /// Get Supabase instance
  static SupabaseClient get supabase => Supabase.instance.client;

  /// Get Auth instance
  static GoTrueClient get auth => Supabase.instance.client.auth;

  /// Get current user
  static User? get currentUser => Supabase.instance.client.auth.currentUser;

  /// Get current user ID
  static String? get userId => Supabase.instance.client.auth.currentUser?.id;

  /// Check if user is authenticated
  static bool get isAuthenticated => Supabase.instance.client.auth.currentUser != null;
}

// Global getters for convenience
SupabaseClient get supabase => SupabaseConfig.supabase;
GoTrueClient get auth => SupabaseConfig.auth;
