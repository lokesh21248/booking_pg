import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static SupabaseClient get client => Supabase.instance.client;
  static GoTrueClient  get auth   => Supabase.instance.client.auth;

  // ─── Auth ─────────────────────────────────────────────────────────────────

  static Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    return client.auth.signUp(
      email: email,
      password: password,
      data: {'full_name': fullName, 'role': 'guest'},
    );
  }

  static Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return client.auth.signInWithPassword(email: email, password: password);
  }

  static Future<void> signOut() async => client.auth.signOut();

  static Session? get currentSession => client.auth.currentSession;
  static User?    get currentUser    => client.auth.currentUser;
  static String?  get accessToken    => currentSession?.accessToken;

  // ─── Profile ──────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>?> getProfile(String userId) async {
    try {
      final res = await client.from('profiles').select().eq('id', userId).maybeSingle();
      return res;
    } catch (e) {
      debugPrint('Error getting profile: $e');
      return null;
    }
  }

  static Future<void> upsertProfile(Map<String, dynamic> data) async {
    await client.from('profiles').upsert(data);
  }

  // ─── Properties ───────────────────────────────────────────────────────────

  /// Get properties using the public_properties view
  static Future<List<Map<String, dynamic>>> getProperties({
    int page = 1,
    int limit = 20,
    double? minPrice,
    double? maxPrice,
    String? type,
    String? city,
  }) async {
    var query = client.from('public_properties').select();

    if (minPrice != null) query = query.gte('price_night', minPrice);
    if (maxPrice != null) query = query.lte('price_night', maxPrice);
    if (type     != null) query = query.eq('type', type);
    if (city     != null) query = query.ilike('city', '%$city%');

    final res = await query
        .order('created_at', ascending: false)
        .range((page - 1) * limit, page * limit - 1);
        
    return List<Map<String, dynamic>>.from(res as List);
  }

  /// Get detailed property info using RPC
  static Future<Map<String, dynamic>> getPropertyById(String id) async {
    final res = await client.rpc('get_property_detail', params: {'p_property_id': id});
    return res as Map<String, dynamic>;
  }

  /// Search properties using RPC
  static Future<List<Map<String, dynamic>>> searchProperties({
    String? city,
    String? type,
    double minPrice = 0,
    double maxPrice = 999999,
    String? searchQuery,
    int limit = 20,
    int offset = 0,
  }) async {
    final res = await client.rpc('search_properties', params: {
      'p_city': city,
      'p_type': type,
      'p_min_price': minPrice,
      'p_max_price': maxPrice,
      'p_search_query': searchQuery,
      'p_limit': limit,
      'p_offset': offset,
    });
    return List<Map<String, dynamic>>.from(res as List);
  }

  // ─── Bookings ─────────────────────────────────────────────────────────────

  /// Create booking using RPC (handles calculation and availability check)
  static Future<Map<String, dynamic>> createBooking({
    required String propertyId,
    required DateTime checkIn,
    required DateTime checkOut,
  }) async {
    final res = await client.rpc('create_booking', params: {
      'p_property_id': propertyId,
      'p_check_in': checkIn.toIso8601String().split('T')[0], // date format
      'p_check_out': checkOut.toIso8601String().split('T')[0],
    });
    
    if (res['error'] != null) {
      throw Exception(res['error']);
    }
    
    return res as Map<String, dynamic>;
  }

  /// Get user bookings using RPC
  static Future<List<Map<String, dynamic>>> getMyBookings() async {
    final res = await client.rpc('get_my_bookings');
    return List<Map<String, dynamic>>.from(res as List);
  }

  /// Check availability using RPC
  static Future<Map<String, dynamic>> checkAvailability({
    required String propertyId,
    required DateTime checkIn,
    required DateTime checkOut,
  }) async {
    final res = await client.rpc('check_availability', params: {
      'p_property_id': propertyId,
      'p_check_in': checkIn.toIso8601String().split('T')[0],
      'p_check_out': checkOut.toIso8601String().split('T')[0],
    });
    return res as Map<String, dynamic>;
  }

  /// Submit review using RPC
  static Future<void> submitReview({
    required String bookingId,
    required int rating,
    String? comment,
  }) async {
    final res = await client.rpc('submit_review', params: {
      'p_booking_id': bookingId,
      'p_rating': rating,
      'p_comment': comment,
    });
    if (res['error'] != null) {
      throw Exception(res['error']);
    }
  }

  static Future<void> cancelBooking(String bookingId) async {
    await client
        .from('bookings')
        .update({'status': 'cancelled'})
        .eq('id', bookingId);
  }

  // ─── Notifications ────────────────────────────────────────────────────────

  static Future<List<Map<String, dynamic>>> getNotifications(String userId) async {
    final res = await client
        .from('notifications')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .limit(50);
    return List<Map<String, dynamic>>.from(res as List);
  }

  static Future<int> getUnreadCount(String userId) async {
    final res = await client
        .from('notifications')
        .select()
        .eq('user_id', userId)
        .eq('is_read', false);
    return (res as List).length;
  }

  static Future<void> markNotificationRead(String id) async {
    await client.from('notifications').update({'is_read': true}).eq('id', id);
  }
}
