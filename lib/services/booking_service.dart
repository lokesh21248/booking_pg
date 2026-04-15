import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/supabase_config.dart';
import '../models/booking_model.dart';

class BookingService {
  final SupabaseClient _supabase = SupabaseConfig.supabase;

  /// Create booking using RPC function
  Future<Map<String, dynamic>> createBooking({
    required String propertyId,
    required DateTime checkIn,
    required DateTime checkOut,
  }) async {
    try {
      final response = await _supabase.rpc(
        'create_booking',
        params: {
          'p_property_id': propertyId,
          'p_check_in': checkIn.toString().split(' ')[0],
          'p_check_out': checkOut.toString().split(' ')[0],
        },
      );

      if (response == null) {
        throw Exception('No response from server');
      }

      final result = response as Map<String, dynamic>;

      if (result.containsKey('error')) {
        throw Exception(result['error'] as String);
      }

      return result;
    } catch (e) {
      throw Exception('Failed to create booking: $e');
    }
  }

  /// Get my bookings
  Future<List<Booking>> getMyBookings() async {
    try {
      final response = await _supabase.rpc('get_my_bookings');

      if (response == null || (response as List).isEmpty) return [];

      return (response as List)
          .map((json) => Booking.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to get bookings: $e');
    }
  }

  /// Get booking details
  Future<Booking?> getBooking(String bookingId) async {
    try {
      final response = await _supabase
          .from('user_bookings')
          .select()
          .eq('id', bookingId)
          .single();

      return Booking.fromJson(response as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to get booking: $e');
    }
  }

  /// Cancel booking
  Future<void> cancelBooking(String bookingId) async {
    try {
      await _supabase
          .from('bookings')
          .update({'status': 'cancelled'})
          .eq('id', bookingId);
    } catch (e) {
      throw Exception('Failed to cancel booking: $e');
    }
  }

  /// Check availability
  Future<bool> checkAvailability({
    required String propertyId,
    required DateTime checkIn,
    required DateTime checkOut,
  }) async {
    try {
      final response = await _supabase.rpc(
        'check_availability',
        params: {
          'p_property_id': propertyId,
          'p_check_in': checkIn.toString().split(' ')[0],
          'p_check_out': checkOut.toString().split(' ')[0],
        },
      );

      if (response == null) {
        return false;
      }

      final result = response as Map<String, dynamic>;
      return result['available'] as bool? ?? false;
    } catch (e) {
      throw Exception('Failed to check availability: $e');
    }
  }

  /// Submit review
  Future<Map<String, dynamic>> submitReview({
    required String bookingId,
    required int rating,
    String? comment,
  }) async {
    try {
      final response = await _supabase.rpc(
        'submit_review',
        params: {
          'p_booking_id': bookingId,
          'p_rating': rating,
          'p_comment': comment,
        },
      );

      if (response == null) {
        throw Exception('No response from server');
      }

      final result = response as Map<String, dynamic>;

      if (result.containsKey('error')) {
        throw Exception(result['error'] as String);
      }

      return result;
    } catch (e) {
      throw Exception('Failed to submit review: $e');
    }
  }

  /// Get property reviews
  Future<List<Review>> getPropertyReviews({
    required String propertyId,
    int limit = 10,
    int offset = 0,
  }) async {
    try {
      final response = await _supabase.rpc(
        'get_property_reviews',
        params: {
          'p_property_id': propertyId,
          'p_limit': limit,
          'p_offset': offset,
        },
      );

      if (response == null || (response as List).isEmpty) return [];

      return (response as List)
          .map((json) => Review.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to get reviews: $e');
    }
  }

  /// Listen to booking status changes
  Stream<List<Booking>> watchMyBookings() {
    final userId = SupabaseConfig.userId;
    if (userId == null) {
      return Stream.empty();
    }

    return _supabase
        .from('user_bookings')
        .on(RealtimeListenTypes.all, ColumnFilter(
          column: 'guest_id',
          value: userId,
        ))
        .asStream()
        .asyncMap((_) async {
      try {
        return await getMyBookings();
      } catch (e) {
        return [];
      }
    });
  }
}
