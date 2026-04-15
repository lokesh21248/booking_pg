import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _handleAuthState(context.read<AuthBloc>().state);
    });
  }

  void _handleAuthState(AuthState state) {
    if (!mounted) return;

    if (!AppConstants.authEnabled) {
      context.go('/home');
      return;
    }

    if (state is AuthAuthenticatedState) {
      context.go('/home');
      return;
    }

    if (state is AuthUnauthenticatedState || state is AuthErrorState) {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (ctx, state) {
        _handleAuthState(state);
      },
      child: Scaffold(
        backgroundColor: AppTheme.background,
        body: Stack(
          children: [
            // Background glow
            Positioned(
              top: -100, left: -80,
              child: Container(
                width: 350, height: 350,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.primary.withValues(alpha: 0.15),
                ),
              ).animate().scaleXY(begin: 0.5, end: 1.2, duration: 2.seconds, curve: Curves.easeOut),
            ),
            Positioned(
              bottom: -80, right: -60,
              child: Container(
                width: 280, height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.secondary.withValues(alpha: 0.1),
                ),
              ).animate().scaleXY(begin: 0.3, end: 1.0, duration: 2.seconds, delay: 300.ms, curve: Curves.easeOut),
            ),

            // Center Logo
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 90, height: 90,
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGrad,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(color: AppTheme.primary.withValues(alpha: 0.4), blurRadius: 32, spreadRadius: 4),
                      ],
                    ),
                    child: const Icon(Icons.home_rounded, color: Colors.white, size: 44),
                  )
                      .animate()
                      .scaleXY(begin: 0.5, end: 1.0, duration: 600.ms, curve: Curves.elasticOut)
                      .fadeIn(duration: 400.ms),
                  const SizedBox(height: 20),
                  Text(
                    'BookingPG',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1,
                          foreground: Paint()
                            ..shader = const LinearGradient(
                              colors: [AppTheme.primaryLight, AppTheme.secondary],
                            ).createShader(const Rect.fromLTWH(0, 0, 200, 50)),
                        ),
                  )
                      .animate(delay: 300.ms)
                      .slideY(begin: 0.3, end: 0, duration: 500.ms, curve: Curves.easeOut)
                      .fadeIn(duration: 500.ms),
                  const SizedBox(height: 8),
                  Text(
                    'Find your perfect stay',
                    style: Theme.of(context).textTheme.bodyMedium,
                  )
                      .animate(delay: 500.ms)
                      .slideY(begin: 0.3, end: 0, duration: 500.ms)
                      .fadeIn(duration: 500.ms),
                ],
              ),
            ),

            // Bottom loader
            Positioned(
              bottom: 60, left: 0, right: 0,
              child: Column(
                children: [
                  SizedBox(
                    width: 32, height: 32,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppTheme.primary.withValues(alpha: 0.6),
                    ),
                  ),
                ]
              ).animate(delay: 900.ms).fadeIn(duration: 400.ms),
            ),
          ],
        ),
      ),
    );
  }
}
