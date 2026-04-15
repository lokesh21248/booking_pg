import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../../booking/bloc/booking_bloc.dart';
import '../../../models/property_model.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../core/widgets/app_snackbar.dart';

class BookingScreen extends StatefulWidget {
  final PropertyModel property;
  const BookingScreen({super.key, required this.property});
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? _checkIn, _checkOut;
  DateTime _focusDay = DateTime.now();
  int _guests = 1;
  final _notesCtrl = TextEditingController();
  bool _pickingCheckIn = true;

  @override
  void dispose() { _notesCtrl.dispose(); super.dispose(); }

  int get _nights => _checkIn != null && _checkOut != null
      ? _checkOut!.difference(_checkIn!).inDays
      : 0;

  double get _total => _nights * widget.property.pricePerNight;

  void _onDaySelected(DateTime day, DateTime focused) {
    setState(() {
      _focusDay = focused;
      if (_pickingCheckIn) {
        _checkIn = day;
        _checkOut = null;
        _pickingCheckIn = false;
      } else {
        if (day.isAfter(_checkIn!)) {
          _checkOut = day;
          _pickingCheckIn = true;
        } else {
          _checkIn = day;
          _checkOut = null;
        }
      }
    });
  }

  void _submit() {
    if (_checkIn == null || _checkOut == null) {
      AppSnackbar.error(context, 'Please select check-in and check-out dates');
      return;
    }
    context.read<BookingBloc>().add(BookingCreateEvent(
      propertyId: widget.property.id,
      checkIn: _checkIn!,
      checkOut: _checkOut!,
      guests: _guests,
      specialRequests: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('dd MMM yyyy');
    return BlocListener<BookingBloc, BookingState>(
      listener: (ctx, state) {
        if (state is BookingErrorState) AppSnackbar.error(ctx, state.message);
        if (state is BookingPaymentReadyState) {
          context.go('/booking-success', extra: {'bookingId': state.intent.bookingId});
        }
      },
      child: Scaffold(
        backgroundColor: AppTheme.background,
        appBar: AppBar(
          backgroundColor: AppTheme.background,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          title: Text('Booking Summary', style: GoogleFonts.outfit(fontWeight: FontWeight.w900, color: AppTheme.textDeep)),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textDeep),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Property summary card
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5))],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(widget.property.thumbnail, width: 80, height: 80, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.property.name, maxLines: 1, 
                              style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textDeep)),
                          const SizedBox(height: 4),
                          Text(widget.property.address, maxLines: 1, 
                              style: GoogleFonts.outfit(fontSize: 12, color: AppTheme.textMuted, fontWeight: FontWeight.w500)),
                          const SizedBox(height: 8),
                          Text('₹${widget.property.pricePerNight.toInt()} / mo', 
                              style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.primary)),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 32),

              // Date Selection
              Text('Select Dates', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDeep)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _SelectDateBox(
                      label: 'START DATE',
                      value: _checkIn != null ? fmt.format(_checkIn!) : 'Select Date',
                      active: _pickingCheckIn,
                      onTap: () => setState(() => _pickingCheckIn = true),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SelectDateBox(
                      label: 'END DATE',
                      value: _checkOut != null ? fmt.format(_checkOut!) : 'Select Date',
                      active: !_pickingCheckIn,
                      onTap: () => setState(() => _pickingCheckIn = false),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Modern Calendar
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 15, offset: const Offset(0, 5))],
                ),
                child: TableCalendar(
                  focusedDay: _focusDay,
                  firstDay: DateTime.now(),
                  lastDay: DateTime.now().add(const Duration(days: 365)),
                  calendarFormat: CalendarFormat.month,
                  headerStyle: HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle: GoogleFonts.outfit(fontWeight: FontWeight.w800, color: AppTheme.textDeep),
                    leftChevronIcon: const Icon(Icons.chevron_left_rounded, color: AppTheme.primary),
                    rightChevronIcon: const Icon(Icons.chevron_right_rounded, color: AppTheme.primary),
                  ),
                  calendarStyle: CalendarStyle(
                    defaultTextStyle: GoogleFonts.outfit(fontWeight: FontWeight.w600),
                    weekendTextStyle: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.grey),
                    todayDecoration: BoxDecoration(color: AppTheme.primary.withValues(alpha: 0.1), shape: BoxShape.circle),
                    selectedDecoration: const BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle),
                    rangeHighlightColor: AppTheme.primary.withValues(alpha: 0.05),
                    rangeStartDecoration: const BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle),
                    rangeEndDecoration: const BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle),
                  ),
                  onDaySelected: _onDaySelected,
                  selectedDayPredicate: (day) => isSameDay(day, _focusDay),
                  onRangeSelected: (start, end, focused) {
                    setState(() { _checkIn = start; _checkOut = end; _focusDay = focused; });
                  },
                ),
              ),

              const SizedBox(height: 32),

              // Room Sharing / Guests
              Text('Sharing Option', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDeep)),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.border.withValues(alpha: 0.5)),
                ),
                child: Row(
                  children: [
                    Text('Number of sharers', style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: AppTheme.textMuted)),
                    const Spacer(),
                    IconButton(
                      onPressed: _guests > 1 ? () => setState(() => _guests--) : null,
                      icon: const Icon(Icons.remove_circle_rounded, color: AppTheme.primary),
                    ),
                    Text('$_guests', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w900, color: AppTheme.textDeep)),
                    IconButton(
                      onPressed: _guests < 4 ? () => setState(() => _guests++) : null,
                      icon: const Icon(Icons.add_circle_rounded, color: AppTheme.primary),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Payment Summary
              if (_nights > 0) ...[
                Text('Pricing Details', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDeep)),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppTheme.border.withValues(alpha: 0.5)),
                  ),
                  child: Column(
                    children: [
                      _PriceLine(label: 'Booking fee', value: '₹500'),
                      const SizedBox(height: 12),
                      _PriceLine(label: 'Monthly rent', value: '₹${widget.property.pricePerNight.toInt()}'),
                      const Divider(height: 32),
                      _PriceLine(label: 'Total Payable', value: '₹${widget.property.pricePerNight.toInt() + 500}', isBold: true),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 48),

              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 5,
                    shadowColor: AppTheme.primary.withValues(alpha: 0.4),
                  ),
                  child: Text('Confirm Booking', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w900)),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class _SelectDateBox extends StatelessWidget {
  final String label, value;
  final bool active;
  final VoidCallback onTap;
  const _SelectDateBox({required this.label, required this.value, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: active ? AppTheme.primary.withValues(alpha: 0.05) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: active ? AppTheme.primary : AppTheme.border.withValues(alpha: 0.5), width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w800, color: active ? AppTheme.primary : AppTheme.textMuted, letterSpacing: 0.5)),
            const SizedBox(height: 4),
            Text(value, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.textDeep)),
          ],
        ),
      ),
    );
  }
}

class _PriceLine extends StatelessWidget {
  final String label, value;
  final bool isBold;
  const _PriceLine({required this.label, required this.value, this.isBold = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.outfit(fontSize: 14, fontWeight: isBold ? FontWeight.w800 : FontWeight.w500, color: isBold ? AppTheme.textDeep : AppTheme.textMuted)),
        Text(value, style: GoogleFonts.outfit(fontSize: 16, fontWeight: isBold ? FontWeight.w900 : FontWeight.w700, color: isBold ? AppTheme.primary : AppTheme.textDeep)),
      ],
    );
  }
}

class _DateBox extends StatelessWidget {
  final String label, value;
  final bool active;
  final VoidCallback onTap;
  const _DateBox({required this.label, required this.value, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.surfaceCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: active ? AppTheme.primary : AppTheme.border, width: active ? 2 : 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: active ? AppTheme.primary : AppTheme.textMuted, fontSize: 11, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(value, style: TextStyle(color: active ? AppTheme.textPrimary : AppTheme.textSecondary, fontWeight: FontWeight.w700, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label, value;
  final bool bold;
  final Color? valueColor;
  const _PriceRow({required this.label, required this.value, this.bold = false, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: AppTheme.textSecondary, fontWeight: bold ? FontWeight.w700 : FontWeight.w400, fontSize: bold ? 16 : 14)),
        Text(value, style: TextStyle(color: valueColor ?? (bold ? AppTheme.textPrimary : AppTheme.textSecondary), fontWeight: bold ? FontWeight.w800 : FontWeight.w600, fontSize: bold ? 18 : 14)),
      ],
    );
  }
}
