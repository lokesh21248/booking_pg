import 'package:equatable/equatable.dart';

// ─── Booking Status ────────────────────────────────────────────────────────────
enum BookingStatus { pending, confirmed, cancelled, paymentFailed, completed }

extension BookingStatusX on BookingStatus {
  String get label => switch (this) {
    BookingStatus.pending       => 'Pending',
    BookingStatus.confirmed     => 'Confirmed',
    BookingStatus.cancelled     => 'Cancelled',
    BookingStatus.paymentFailed => 'Payment Failed',
    BookingStatus.completed     => 'Completed',
  };

  static BookingStatus fromString(String s) => switch (s) {
    'confirmed'      => BookingStatus.confirmed,
    'cancelled'      => BookingStatus.cancelled,
    'payment_failed' => BookingStatus.paymentFailed,
    'completed'      => BookingStatus.completed,
    _                => BookingStatus.pending,
  };
}

// ─── Booking Model ─────────────────────────────────────────────────────────────
class BookingModel extends Equatable {
  final String id;
  final String propertyId;
  final String guestId;
  final DateTime checkIn;
  final DateTime checkOut;
  final int guests;
  final double totalAmount;
  final BookingStatus status;
  final String? razorpayOrderId;
  final String? razorpayPaymentId;
  final String? specialRequests;
  final DateTime? paidAt;
  final DateTime? cancelledAt;
  final DateTime createdAt;

  // Joined from property
  final String? propertyName;
  final String? propertyAddress;
  final String? propertyImage;

  const BookingModel({
    required this.id,
    required this.propertyId,
    required this.guestId,
    required this.checkIn,
    required this.checkOut,
    required this.guests,
    required this.totalAmount,
    required this.status,
    this.razorpayOrderId,
    this.razorpayPaymentId,
    this.specialRequests,
    this.paidAt,
    this.cancelledAt,
    required this.createdAt,
    this.propertyName,
    this.propertyAddress,
    this.propertyImage,
  });

  int get nights => checkOut.difference(checkIn).inDays;

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    final property = json['properties'] as Map<String, dynamic>?;
    final images   = property?['property_images'] as List<dynamic>?;

    return BookingModel(
      id: json['id'] as String,
      propertyId: json['property_id'] as String,
      guestId: json['guest_id'] as String,
      checkIn: DateTime.parse(json['check_in'] as String),
      checkOut: DateTime.parse(json['check_out'] as String),
      guests: json['guests'] as int? ?? 1,
      totalAmount: (json['total_amount'] as num).toDouble(),
      status: BookingStatusX.fromString(json['status'] as String? ?? 'pending'),
      razorpayOrderId: json['razorpay_order_id'] as String?,
      razorpayPaymentId: json['razorpay_payment_id'] as String?,
      specialRequests: json['special_requests'] as String?,
      paidAt: json['paid_at'] != null ? DateTime.parse(json['paid_at'] as String) : null,
      cancelledAt: json['cancelled_at'] != null ? DateTime.parse(json['cancelled_at'] as String) : null,
      createdAt: DateTime.parse(json['created_at'] as String),
      propertyName: property?['name'] as String?,
      propertyAddress: property?['address'] as String?,
      propertyImage: images != null && images.isNotEmpty
          ? images.first['image_url'] as String?
          : null,
    );
  }

  @override
  List<Object?> get props => [id, status, totalAmount];
}

// ─── Payment Intent ────────────────────────────────────────────────────────────
class PaymentIntent {
  final String bookingId;
  final String razorpayOrderId;
  final int amount;       // in paise
  final String currency;
  final String keyId;

  const PaymentIntent({
    required this.bookingId,
    required this.razorpayOrderId,
    required this.amount,
    required this.currency,
    required this.keyId,
  });

  factory PaymentIntent.fromJson(Map<String, dynamic> json) {
    final booking = json['booking'] as Map<String, dynamic>;
    final payment = json['payment'] as Map<String, dynamic>;
    return PaymentIntent(
      bookingId: booking['id'] as String,
      razorpayOrderId: payment['razorpay_order_id'] as String,
      amount: payment['amount'] as int,
      currency: payment['currency'] as String? ?? 'INR',
      keyId: payment['key_id'] as String,
    );
  }
}
