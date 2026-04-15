import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_constants.dart';
import '../../features/auth/bloc/auth_bloc.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/onboarding_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/home/screens/main_shell.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/home/screens/saved_screen.dart';
import '../../features/property/screens/property_map_screen.dart';
import '../../features/property/screens/property_detail_screen.dart';
import '../../features/home/screens/search_screen.dart';
import '../../features/booking/screens/booking_screen.dart';
import '../../features/booking/screens/booking_success_screen.dart';
import '../../features/booking/screens/my_bookings_screen.dart';
import '../../features/notifications/screens/notifications_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../models/property_model.dart';

class AppRouter {
  static const _authRoutes = <String>{
    '/splash',
    '/onboarding',
    '/login',
    '/register',
  };

  static bool _requiresAuth(String location) {
    return location.startsWith('/home') ||
        location.startsWith('/saved') ||
        location.startsWith('/bookings') ||
        location.startsWith('/maps') ||
        location.startsWith('/search') ||
        location.startsWith('/notifications') ||
        location.startsWith('/profile') ||
        location.startsWith('/property') ||
        location.startsWith('/booking');
  }

  static GoRouter router(BuildContext context) {
    return GoRouter(
      initialLocation: AppConstants.authEnabled ? '/splash' : '/home',
      redirect: (ctx, state) {
        final loc = state.matchedLocation;
        
        // If auth is disabled, always redirect from auth routes to home, 
        // and allow all other routes.
        if (!AppConstants.authEnabled) {
          if (_authRoutes.contains(loc)) {
            return '/home';
          }
          return null;
        }

        final authState = ctx.read<AuthBloc>().state;
        final isAuth = authState is AuthAuthenticatedState;
        final isLoading = authState is AuthInitialState || authState is AuthLoadingState;

        if (loc == '/splash') return null;
        if (loc == '/onboarding') return '/login';
        if (isLoading)  return null;
        if (!isAuth && _requiresAuth(loc)) return '/login';
        if (isAuth && _authRoutes.contains(loc)) return '/home';
        return null;
      },
      refreshListenable: GoRouterAuthNotifier(context.read<AuthBloc>()),
      routes: [
        GoRoute(path: '/splash',     builder: (_, __) => const SplashScreen()),
        GoRoute(path: '/onboarding', builder: (_, __) => const OnboardingScreen()),
        GoRoute(path: '/login',      builder: (_, __) => const LoginScreen()),
        GoRoute(path: '/register',   builder: (_, __) => const RegisterScreen()),

        ShellRoute(
          routes: [
            GoRoute(path: '/home',          builder: (_, __) => const HomeScreen()),
            GoRoute(path: '/saved',         builder: (_, __) => const SavedScreen()),
            GoRoute(path: '/bookings',      builder: (_, __) => const MyBookingsScreen()),
            GoRoute(path: '/maps',          builder: (_, __) => const PropertyMapScreen()),
            GoRoute(path: '/profile',       builder: (_, __) => const ProfileScreen()),
          ],
          builder: (_, state, child) => MainShell(location: state.matchedLocation, child: child),
        ),
        GoRoute(path: '/search', builder: (_, __) => const SearchScreen()),
        GoRoute(path: '/notifications', builder: (_, __) => const NotificationsScreen()),
        GoRoute(path: '/my-bookings', redirect: (_, __) => '/bookings'),

        GoRoute(
          path: '/property/:id',
          builder: (_, state) => PropertyDetailScreen(
            propertyId: state.pathParameters['id']!,
            property: state.extra as PropertyModel?,
          ),
        ),
        GoRoute(
          path: '/booking',
          builder: (_, state) => BookingScreen(property: state.extra as PropertyModel),
        ),
        GoRoute(
          path: '/booking-success',
          builder: (_, state) => BookingSuccessScreen(
            bookingId: (state.extra as Map?)?['bookingId'] as String? ?? '',
          ),
        ),
      ],
      errorBuilder: (_, state) => Scaffold(
        body: Center(child: Text('Page not found: ${state.error}')),
      ),
    );
  }
}

class GoRouterAuthNotifier extends ChangeNotifier {
  GoRouterAuthNotifier(AuthBloc bloc) {
    bloc.stream.listen((_) => notifyListeners());
  }
}
