import 'package:go_router/go_router.dart';
import 'package:speak_sync_app/features/auth/presentation/splash_screen.dart';
import 'package:speak_sync_app/features/auth/presentation/login_screen.dart';
import 'package:speak_sync_app/features/auth/presentation/register_screen.dart';
import 'package:speak_sync_app/features/home/presentation/home_screen.dart';

/// App router configuration with GoRouter
class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      // Splash screen
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Login screen
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      
      // Register screen
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      
      // Home screen with bottom navigation
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}
