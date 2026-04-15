import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../booking/bloc/booking_bloc.dart';
import '../../../models/booking_model.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_snackbar.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});
  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> with SingleTickerProviderStateMixin {
  late final TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 3, vsync: this);
    _loadBookings();
  }

  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  void _loadBookings() {
    final auth = context.read<AuthBloc>().state;
    if (auth is AuthAuthenticatedState) {
      context.read<BookingBloc>().add(BookingLoadMyEvent(auth.user.id));
    }
  }

  List<BookingModel> _filter(List<BookingModel> all, int tab) {
    return switch (tab) {
      0 => all.where((b) => b.status == BookingStatus.confirmed || b.status == BookingStatus.pending).toList(),
      1 => all.where((b) => b.status == BookingStatus.completed).toList(),
      2 => all.where((b) => b.status == BookingStatus.cancelled || b.status == BookingStatus.paymentFailed).toList(),
      _ => all,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text('My Bookings', style: GoogleFonts.outfit(fontWeight: FontWeight.w900, color: AppTheme.textDeep)),
        bottom: TabBar(
          controller: _tab,
          labelColor: AppTheme.primary,
          unselectedLabelColor: AppTheme.textMuted,
          indicatorColor: AppTheme.primary,
          indicatorWeight: 3,
          indicatorSize: TabBarIndicatorSize.tab,
          labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 14),
          unselectedLabelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 14),
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'History'),
            Tab(text: 'Cancelled'),
          ],
        ),
      ),
      body: BlocConsumer<BookingBloc, BookingState>(
        listener: (ctx, state) {
          if (state is BookingCancelledState) {
            AppSnackbar.success(ctx, 'Booking cancelled successfully');
            _loadBookings();
          }
          if (state is BookingErrorState) AppSnackbar.error(ctx, state.message);
        },
        builder: (ctx, state) {
          if (state is BookingLoadingState) {
            return const Center(child: CircularProgressIndicator(color: AppTheme.primary));
          }

          List<BookingModel> all = [];
          if (state is BookingListLoadedState) all = state.bookings;

          return TabBarView(
            controller: _tab,
            children: [0, 1, 2].map((t) {
              final filtered = _filter(all, t);
              if (filtered.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(color: AppTheme.primary.withValues(alpha: 0.05), shape: BoxShape.circle),
                        child: Text(['📅', '✅', '❌'][t], style: const TextStyle(fontSize: 48)),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        ['No active bookings yet', 'Your booking history', 'No cancelled bookings'][t],
                        style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDeep),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Looks like you haven\'t made any ${['active', 'completed', 'cancelled'][t]} bookings.',
                        style: GoogleFonts.outfit(fontSize: 14, color: AppTheme.textMuted, fontWeight: FontWeight.w500),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              }
              return RefreshIndicator(
                color: AppTheme.primary,
                onRefresh: () async => _loadBookings(),
                child: ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: filtered.length,
                  itemBuilder: (context, i) => _BookingItemCard(
                    booking: filtered[i],
                    onCancel: () => ctx.read<BookingBloc>().add(BookingCancelEvent(filtered[i].id)),
                  ).animate(delay: (i * 100).ms).fadeIn().slideY(begin: 0.1, end: 0),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class _BookingItemCard extends StatelessWidget {
  final BookingModel booking;
  final VoidCallback onCancel;
  const _BookingItemCard({required this.booking, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('dd MMM yyyy');
    final statusColor = switch (booking.status) {
      BookingStatus.confirmed     => Colors.green,
      BookingStatus.pending       => Colors.orange,
      BookingStatus.cancelled     => Colors.red,
      BookingStatus.paymentFailed => Colors.red,
      BookingStatus.completed     => AppTheme.primary,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5))],
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.5)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    booking.propertyImage ?? 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=200',
                    width: 80, height: 80, fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(booking.propertyName ?? 'Property', 
                                style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textDeep),
                                maxLines: 1, overflow: TextOverflow.ellipsis),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                            child: Text(booking.status.label.toUpperCase(), 
                                style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w900, color: statusColor)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(booking.propertyAddress ?? 'Address info...', 
                          style: GoogleFonts.outfit(fontSize: 12, color: AppTheme.textMuted, fontWeight: FontWeight.w500),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 8),
                      Text('₹${booking.totalAmount.toInt()} Total', 
                          style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.primary)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppTheme.border),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _BookingDate(label: 'CHECK-IN', date: fmt.format(booking.checkIn)),
                Container(width: 1, height: 30, color: AppTheme.border),
                _BookingDate(label: 'CHECK-OUT', date: fmt.format(booking.checkOut)),
                const Spacer(),
                if (booking.status == BookingStatus.confirmed || booking.status == BookingStatus.pending)
                  TextButton(
                    onPressed: onCancel,
                    child: Text('Cancel', style: GoogleFonts.outfit(color: Colors.red, fontWeight: FontWeight.w800, fontSize: 13)),
                  )
                else
                  TextButton(
                    onPressed: () {},
                    child: Text('Details', style: GoogleFonts.outfit(color: AppTheme.primary, fontWeight: FontWeight.w800, fontSize: 13)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BookingDate extends StatelessWidget {
  final String label, date;
  const _BookingDate({required this.label, required this.date});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w700, color: AppTheme.textMuted, letterSpacing: 0.5)),
        const SizedBox(height: 2),
        Text(date, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w800, color: AppTheme.textDeep)),
      ],
    );
  }
}

class _BookingCard extends StatelessWidget {
  final BookingModel booking;
  final VoidCallback onCancel;
  const _BookingCard({required this.booking, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('dd MMM yyyy');
    final statusColor = switch (booking.status) {
      BookingStatus.confirmed     => AppTheme.success,
      BookingStatus.pending       => AppTheme.warning,
      BookingStatus.cancelled     => AppTheme.error,
      BookingStatus.paymentFailed => AppTheme.error,
      BookingStatus.completed     => AppTheme.secondary,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Property image
          if (booking.propertyImage != null)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.network(booking.propertyImage!, height: 140, width: double.infinity, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(height: 140, color: AppTheme.surfaceMd, child: const Icon(Icons.home_rounded, size: 48, color: AppTheme.textMuted))),
            ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(booking.propertyName ?? 'Property', maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w700, color: AppTheme.textPrimary, fontSize: 16)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: statusColor.withValues(alpha: 0.3)),
                      ),
                      child: Text(booking.status.label, style: TextStyle(color: statusColor, fontWeight: FontWeight.w700, fontSize: 11)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (booking.propertyAddress != null)
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, color: AppTheme.textMuted, size: 13),
                      const SizedBox(width: 4),
                      Expanded(child: Text(booking.propertyAddress!, maxLines: 1, style: Theme.of(context).textTheme.bodySmall)),
                    ],
                  ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppTheme.surfaceMd, borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      Expanded(child: _InfoCol(label: 'Check-in', value: fmt.format(booking.checkIn))),
                      Container(width: 1, height: 36, color: AppTheme.border),
                      Expanded(child: _InfoCol(label: 'Check-out', value: fmt.format(booking.checkOut), center: true)),
                      Container(width: 1, height: 36, color: AppTheme.border),
                      Expanded(child: _InfoCol(label: 'Nights', value: '${booking.nights}', center: true)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total: ₹${booking.totalAmount.toStringAsFixed(0)}',
                        style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w800, fontSize: 18)),
                    if (booking.status == BookingStatus.confirmed || booking.status == BookingStatus.pending)
                      TextButton(
                        onPressed: onCancel,
                        style: TextButton.styleFrom(foregroundColor: AppTheme.error),
                        child: const Text('Cancel'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCol extends StatelessWidget {
  final String label, value;
  final bool center;
  const _InfoCol({required this.label, required this.value, this.center = false});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11, fontWeight: FontWeight.w500), textAlign: center ? TextAlign.center : TextAlign.left),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w700, fontSize: 13), textAlign: center ? TextAlign.center : TextAlign.left),
      ],
    );
  }
}
