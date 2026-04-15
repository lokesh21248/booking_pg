import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'config/environment.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/property_repository.dart';
import 'data/repositories/booking_repository.dart';
import 'data/repositories/notification_repository.dart';
import 'features/auth/bloc/auth_bloc.dart';
import 'features/property/bloc/property_bloc.dart';
import 'features/booking/bloc/booking_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: AppTheme.white,
    systemNavigationBarIconBrightness: Brightness.dark,
  ));

  try {
    await Supabase.initialize(
      url: Environment.supabaseUrl,
      anonKey: Environment.supabaseAnonKey,
    );
    debugPrint('✅ Supabase initialized successfully');
  } catch (e) {
    debugPrint('❌ Supabase initialization failed: $e');
  }

  runApp(const BookingPGApp());
}

class BookingPGApp extends StatelessWidget {
  const BookingPGApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => AuthRepository()),
        RepositoryProvider(create: (_) => PropertyRepository()),
        RepositoryProvider(create: (_) => BookingRepository()),
        RepositoryProvider(create: (_) => NotificationRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (ctx) {
              final bloc = AuthBloc(ctx.read<AuthRepository>());
              if (AppConstants.authEnabled) {
                bloc.add(AuthCheckStatusEvent());
              }
              return bloc;
            },
          ),
          BlocProvider(
            create: (ctx) => PropertyBloc(ctx.read<PropertyRepository>()),
          ),
          BlocProvider(
            create: (ctx) => BookingBloc(ctx.read<BookingRepository>()),
          ),
        ],
        child: Builder(
          builder: (context) => MaterialApp.router(
            title: 'BookingPG',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.darkTheme,
            routerConfig: AppRouter.router(context),
          ),
        ),
      ),
    );
  }
}
