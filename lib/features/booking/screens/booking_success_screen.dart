import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_button.dart';

class BookingSuccessScreen extends StatelessWidget {
  final String bookingId;
  const BookingSuccessScreen({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Success icon
                Container(
                  width: 120, height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.success.withValues(alpha: 0.1),
                    border: Border.all(color: AppTheme.success.withValues(alpha: 0.3), width: 3),
                    boxShadow: [BoxShadow(color: AppTheme.success.withValues(alpha: 0.2), blurRadius: 40, spreadRadius: 5)],
                  ),
                  child: const Icon(Icons.check_circle_outline_rounded, color: AppTheme.success, size: 60),
                )
                    .animate()
                    .scaleXY(begin: 0.5, end: 1.0, duration: 600.ms, curve: Curves.elasticOut)
                    .fadeIn(duration: 400.ms),

                const SizedBox(height: 32),

                Text('Booking Confirmed! 🎉',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w800),
                    textAlign: TextAlign.center)
                    .animate(delay: 300.ms).fadeIn().slideY(begin: 0.2, end: 0),

                const SizedBox(height: 12),

                Text('Your booking has been confirmed successfully. Check your email for details.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
                    textAlign: TextAlign.center)
                    .animate(delay: 400.ms).fadeIn(),

                const SizedBox(height: 24),

                if (bookingId.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceCard,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Column(
                      children: [
                        const Text('Booking ID', style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                        const SizedBox(height: 4),
                        Text(bookingId.substring(0, 8).toUpperCase(),
                            style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w800, fontSize: 20, letterSpacing: 3)),
                      ],
                    ),
                  ).animate(delay: 500.ms).fadeIn().slideY(begin: 0.1, end: 0),

                const SizedBox(height: 48),

                GradientButton(
                  text: 'View My Bookings',
                  icon: Icons.arrow_outward_rounded,
                  onPressed: () => context.go('/bookings'),
                ).animate(delay: 600.ms).fadeIn().slideY(begin: 0.1, end: 0),

                const SizedBox(height: 16),

                OutlinedButton(
                  onPressed: () => context.go('/home'),
                  child: const Text('Back to Home'),
                ).animate(delay: 650.ms).fadeIn(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
