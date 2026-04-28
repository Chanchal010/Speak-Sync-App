import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// App color scheme based on UI references
/// - Dark theme with purple/pink gradients
/// - Soft colors that don't hurt eyes
class AppColors {
  // Background colors - Dark gradient
  static const backgroundDark = Color(0xFF0A0E27);
  static const backgroundMedium = Color(0xFF1A1F3A);
  static const surfaceDark = Color(0xFF1E2340);
  
  // Primary gradient - Purple to Pink (AI infinity logo colors)
  static const primaryPurple = Color(0xFF6B46F5);
  static const primaryPink = Color(0xFFE94D88);
  
  // Accent colors
  static const accentOrange = Color(0xFFFF8C42);
  static const accentBlue = Color(0xFF4D9BF5);
  
  // Success/Error/Warning - Soft versions
  static const successGreen = Color(0xFF4ECDC4);
  static const errorRed = Color(0xFFE94D5C);
  static const warningYellow = Color(0xFFFFC947);
  
  // Priority colors (from calendar UI)
  static const priorityVeryImportant = Color(0xFFE94D5C); // Red
  static const priorityMediumImportant = Color(0xFFFFC947); // Yellow
  static const priorityNotImportant = Color(0xFF4ECDC4); // Green
  
  // Text colors
  static const textWhite = Color(0xFFFFFFFF);
  static const textLight = Color(0xFFB8B8D2);
  static const textGray = Color(0xFF8E8EA9);
  static const textDisabled = Color(0xFF5E5E7A);
  
  // Gradient definitions
  static const primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryPurple, primaryPink],
  );
  
  static const backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [backgroundDark, backgroundMedium],
  );
  
  static const cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1E2340),
      Color(0xFF252A48),
    ],
  );
}

/// App theme configuration
class AppTheme {
  // Dark theme (primary theme)
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    
    // Color scheme
    colorScheme: ColorScheme.dark(
      primary: AppColors.primaryPurple,
      secondary: AppColors.primaryPink,
      surface: AppColors.surfaceDark,
      background: AppColors.backgroundDark,
      error: AppColors.errorRed,
      onPrimary: AppColors.textWhite,
      onSecondary: AppColors.textWhite,
      onSurface: AppColors.textLight,
      onBackground: AppColors.textWhite,
    ),
    
    scaffoldBackgroundColor: AppColors.backgroundDark,
    
    // App bar theme
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.textWhite),
      titleTextStyle: TextStyle(
        color: AppColors.textWhite,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    
    // Card theme
    cardTheme: CardThemeData(
      color: AppColors.surfaceDark,
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    
    // Input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceDark.withOpacity(0.8),
      
      // Border styles
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.primaryPurple,
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.errorRed,
          width: 2,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.errorRed,
          width: 2,
        ),
      ),
      
      // Text styles
      hintStyle: const TextStyle(
        color: AppColors.textGray,
        fontSize: 14,
      ),
      labelStyle: const TextStyle(
        color: AppColors.textLight,
        fontSize: 14,
      ),
      errorStyle: const TextStyle(
        color: AppColors.errorRed,
        fontSize: 12,
      ),
      
      // Content padding
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
    ),
    
    // Elevated button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryPurple,
        foregroundColor: AppColors.textWhite,
        elevation: 4,
        shadowColor: AppColors.primaryPurple.withOpacity(0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 16,
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    
    // Text button theme
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryPurple,
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    
    // Outlined button theme
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textWhite,
        side: const BorderSide(
          color: AppColors.primaryPurple,
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 16,
        ),
      ),
    ),
    
    // Icon theme
    iconTheme: const IconThemeData(
      color: AppColors.textLight,
      size: 24,
    ),
    
    // Divider theme
    dividerTheme: DividerThemeData(
      color: AppColors.textDisabled.withOpacity(0.3),
      thickness: 1,
      space: 1,
    ),
    
    // Bottom navigation theme
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.backgroundMedium,
      selectedItemColor: AppColors.primaryPurple,
      unselectedItemColor: AppColors.textGray,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),
    
    // Text theme - Using Inter font from Google Fonts
    textTheme: GoogleFonts.interTextTheme(
      const TextTheme(
        // Display
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.textWhite,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: AppColors.textWhite,
        ),
        displaySmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColors.textWhite,
        ),
        
        // Headline
        headlineLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.textWhite,
        ),
        headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.textWhite,
        ),
        headlineSmall: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: AppColors.textWhite,
        ),
        
        // Title
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.textWhite,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.textWhite,
        ),
        titleSmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.textLight,
        ),
        
        // Body
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: AppColors.textLight,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: AppColors.textLight,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.normal,
          color: AppColors.textGray,
        ),
        
        // Label
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.textWhite,
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.textLight,
        ),
        labelSmall: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: AppColors.textGray,
        ),
      ),
    ),
  );
}
