import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../models/booking_model.dart';
import '../../../data/repositories/booking_repository.dart';

// ─── Events ───────────────────────────────────────────────────────────────────
abstract class BookingEvent extends Equatable {
  @override List<Object?> get props => [];
}

class BookingCreateEvent extends BookingEvent {
  final String propertyId;
  final DateTime checkIn, checkOut;
  final int guests;
  final String? specialRequests;
  BookingCreateEvent({
    required this.propertyId,
    required this.checkIn,
    required this.checkOut,
    required this.guests,
    this.specialRequests,
  });
  @override List<Object?> get props => [propertyId, checkIn, checkOut, guests];
}

class BookingLoadMyEvent extends BookingEvent {
  final String userId;
  BookingLoadMyEvent(this.userId);
  @override List<Object?> get props => [userId];
}

class BookingCancelEvent extends BookingEvent {
  final String bookingId;
  BookingCancelEvent(this.bookingId);
  @override List<Object?> get props => [bookingId];
}

class BookingConfirmPaymentEvent extends BookingEvent {
  final String bookingId, paymentId, orderId, signature;
  BookingConfirmPaymentEvent({
    required this.bookingId,
    required this.paymentId,
    required this.orderId,
    required this.signature,
  });
  @override List<Object?> get props => [bookingId, paymentId];
}

// ─── States ───────────────────────────────────────────────────────────────────
abstract class BookingState extends Equatable {
  @override List<Object?> get props => [];
}
class BookingInitialState extends BookingState {}
class BookingLoadingState extends BookingState {}

class BookingPaymentReadyState extends BookingState {
  final PaymentIntent intent;
  BookingPaymentReadyState(this.intent);
  @override List<Object?> get props => [intent];
}

class BookingListLoadedState extends BookingState {
  final List<BookingModel> bookings;
  BookingListLoadedState(this.bookings);
  @override List<Object?> get props => [bookings];
}

class BookingConfirmedState extends BookingState {}
class BookingCancelledState extends BookingState {}

class BookingErrorState extends BookingState {
  final String message;
  BookingErrorState(this.message);
  @override List<Object?> get props => [message];
}

// ─── BLoC ─────────────────────────────────────────────────────────────────────
class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final BookingRepository _repo;

  BookingBloc(this._repo) : super(BookingInitialState()) {
    on<BookingCreateEvent>(_onCreate);
    on<BookingLoadMyEvent>(_onLoadMy);
    on<BookingCancelEvent>(_onCancel);
    on<BookingConfirmPaymentEvent>(_onConfirmPayment);
  }

  Future<void> _onCreate(BookingCreateEvent event, Emitter<BookingState> emit) async {
    emit(BookingLoadingState());
    try {
      final intent = await _repo.createBooking(
        propertyId: event.propertyId,
        checkIn: event.checkIn,
        checkOut: event.checkOut,
      );
      emit(BookingPaymentReadyState(intent));
    } catch (e) {
      emit(BookingErrorState(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onLoadMy(BookingLoadMyEvent event, Emitter<BookingState> emit) async {
    emit(BookingLoadingState());
    try {
      final bookings = await _repo.getMyBookings();
      emit(BookingListLoadedState(bookings));
    } catch (e) {
      emit(BookingErrorState(e.toString()));
    }
  }

  Future<void> _onCancel(BookingCancelEvent event, Emitter<BookingState> emit) async {
    emit(BookingLoadingState());
    try {
      await _repo.cancelBooking(event.bookingId);
      emit(BookingCancelledState());
    } catch (e) {
      emit(BookingErrorState(e.toString()));
    }
  }

  Future<void> _onConfirmPayment(BookingConfirmPaymentEvent event, Emitter<BookingState> emit) async {
    emit(BookingLoadingState());
    try {
      // Payment confirmation is handled by backend RPC
      // Just emit success for now
      emit(BookingConfirmedState());
    } catch (e) {
      emit(BookingErrorState(e.toString()));
    }
  }
}
