import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:speak_sync_app/core/di/injection.dart';
import 'package:speak_sync_app/core/di/service_locator.dart';
import 'package:speak_sync_app/shared/theme/app_theme.dart';
import 'package:speak_sync_app/routes/app_router.dart';

void main() async {
  // Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  // Setup dependency injection
  await setupDI();
  await setupServiceLocator();
  
  // Set system UI overlay style (status bar)
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  
  runApp(const SpeakSyncApp());
}

class SpeakSyncApp extends StatelessWidget {
  const SpeakSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Speak-Sync',
      debugShowCheckedModeBanner: false,
      
      // Dark theme with purple/pink gradients
      theme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      
      // Router configuration
      routerConfig: AppRouter.router,
    );
  }
}
