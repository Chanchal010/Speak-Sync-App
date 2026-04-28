import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';
import 'package:speak_sync_app/shared/widgets/ai_infinity_logo.dart';
import 'package:speak_sync_app/core/di/injection.dart';
import 'package:speak_sync_app/features/auth/data/repositories/auth_repository.dart';

/// Splash screen with AI infinity logo animation
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  Future<void> _checkAuthAndNavigate() async {
    // Wait for animation
    await Future.delayed(const Duration(seconds: 2));
    
    if (!mounted) return;
    
    try {
      final authRepo = getIt<AuthRepository>();
      final isLoggedIn = await authRepo.isLoggedIn();
      
      print('🔍 SplashScreen: isLoggedIn = $isLoggedIn');
      
      if (isLoggedIn) {
        // Try to get profile to verify token is valid
        try {
          print('🔍 SplashScreen: Validating token with getProfile...');
          await authRepo.getProfile();
          print('✅ SplashScreen: Token valid, navigating to home');
          // Token is valid, go to home
          if (mounted) context.go('/home');
        } catch (e) {
          print('❌ SplashScreen: Token invalid or expired: $e');
          // Token expired or invalid, go to login
          if (mounted) context.go('/login');
        }
      } else {
        print('❌ SplashScreen: No token found, navigating to login');
        // No token, go to login
        if (mounted) context.go('/login');
      }
    } catch (e) {
      print('❌ SplashScreen: Error checking auth: $e');
      // Error checking auth, go to login
      if (mounted) context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // AI Infinity Logo with animation
              const AIInfinityLogo(
                size: 180,
                animate: true,
              ),
              
              const SizedBox(height: 40),
              
              // App name
              ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.primaryGradient.createShader(
                  Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                ),
                child: const Text(
                  'Speak-Sync',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textWhite,
                  ),
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Tagline
              const Text(
                'AI-Powered Personal Assistant',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textLight,
                  letterSpacing: 1.2,
                ),
              ),
              
              const SizedBox(height: 60),
              
              // Loading indicator
              const SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  color: AppColors.primaryPurple,
                  strokeWidth: 3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
