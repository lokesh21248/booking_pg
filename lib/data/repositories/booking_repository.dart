import '../../models/booking_model.dart';
import '../services/supabase_service.dart';

class BookingRepository {
  Future<PaymentIntent> createBooking({
    required String propertyId,
    required DateTime checkIn,
    required DateTime checkOut,
  }) async {
    final data = await SupabaseService.createBooking(
      propertyId: propertyId,
      checkIn: checkIn,
      checkOut: checkOut,
    );
    return PaymentIntent.fromJson(data);
  }

  Future<List<BookingModel>> getMyBookings() async {
    final data = await SupabaseService.getMyBookings();
    return data.map(BookingModel.fromJson).toList();
  }

  Future<void> cancelBooking(String bookingId) async {
    await SupabaseService.cancelBooking(bookingId);
  }
}
