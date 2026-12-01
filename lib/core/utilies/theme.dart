
import 'package:flutter/material.dart';

// ==========================================
// 1. VENUE NEXUS COLOR PALETTE
// ==========================================

class AppColors {

  // Primary Colors
  static const Color primary = Color(0xFF651C32);
  static const Color darkBurgundy = Color(0xFF58182C);
  static const Color secondary = Color(0xFF713044);
  static const Color mutedBurgundy = Color(0xFF7D3548);

  // Accent Colors
  static const Color champagne = Color(0xFFD4AF70);
  static const Color lightChampagne = Color(0xFFE8D5AE);

  // Background Colors
  static const Color background = Color(0xFFFAF7F2);
  static const Color white = Color(0xFFFFFFFF);
  static const Color inputBackground = Color(0xFFF8F5F2);

  // Text Colors
  static const Color charcoal = Color(0xFF292929);
  static const Color grey = Color(0xFF8B8585);
  static const Color lightGrey = Color(0xFFEAE5E2);

  // Sidebar Colors
  static const Color sidebar = Color(0xFF651C32);
  static const Color sidebarSelected = Color(0xFF713044);

  // Status Colors
  static const Color success = Color(0xFF477C5B);
  static const Color warning = Color(0xFFD49B45);
  static const Color error = Color(0xFFB83B45);
  static const Color info = Color(0xFF587D9B);

  // Gradient Colors
  static const Color gradientTop = Color(0xFF713044);
  static const Color gradientMiddle = Color(0xFF54202F);
  static const Color gradientBottom = Color(0xFF401725);
}


// ==========================================
// 2. APPLICATION THEME
// ==========================================

class AppTheme {

  static ThemeData lightTheme = ThemeData(

    useMaterial3: true,

    brightness: Brightness.light,

    // Main Colors
    primaryColor: AppColors.primary,

    scaffoldBackgroundColor: AppColors.background,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.champagne,
      surface: AppColors.white,
      error: AppColors.error,
      onPrimary: AppColors.white,
      onSecondary: AppColors.charcoal,
      onSurface: AppColors.charcoal,
    ),

    // ======================================
    // 3. APP BAR THEME
    // ======================================

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.charcoal,
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(
        color: AppColors.primary,
      ),
      titleTextStyle: TextStyle(
        color: AppColors.charcoal,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),

    // ======================================
    // 4. TEXT THEME
    // ======================================

    textTheme: const TextTheme(

      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.charcoal,
      ),

      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.charcoal,
      ),

      headlineSmall: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.charcoal,
      ),

      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.charcoal,
      ),

      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.charcoal,
      ),

      bodyLarge: TextStyle(
        fontSize: 14,
        color: AppColors.charcoal,
      ),

      bodyMedium: TextStyle(
        fontSize: 13,
        color: AppColors.charcoal,
      ),

      bodySmall: TextStyle(
        fontSize: 11,
        color: AppColors.grey,
      ),

    ),

    // ======================================
    // 5. ELEVATED BUTTON THEME
    // ======================================

    elevatedButtonTheme: ElevatedButtonThemeData(

      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 0,

        padding: const EdgeInsets.symmetric(
          horizontal: 22,
          vertical: 14,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(9),
        ),

        textStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // ======================================
    // 6. TEXT BUTTON THEME
    // ======================================

    textButtonTheme: TextButtonThemeData(

      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,

        textStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // ======================================
    // 7. INPUT FIELD THEME
    // ======================================

    inputDecorationTheme: InputDecorationTheme(

      filled: true,
      fillColor: AppColors.inputBackground,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 14,
      ),

      hintStyle: const TextStyle(
        color: AppColors.grey,
        fontSize: 13,
      ),

      labelStyle: const TextStyle(
        color: AppColors.grey,
        fontSize: 13,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: AppColors.lightGrey,
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: AppColors.lightGrey,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.5,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: AppColors.error,
        ),
      ),

    ),

    // ======================================
    // 8. CARD THEME
    // ======================================

    cardColor: AppColors.white,

    // ======================================
    // 9. ICON THEME
    // ======================================

    iconTheme: const IconThemeData(
      color: AppColors.primary,
      size: 22,
    ),

    // ======================================
    // 10. DIVIDER THEME
    // ======================================

    dividerTheme: const DividerThemeData(
      color: AppColors.lightGrey,
      thickness: 1,
      space: 1,
    ),

    // ======================================
    // 11. DRAWER THEME
    // ======================================

    drawerTheme: const DrawerThemeData(
      backgroundColor: AppColors.sidebar,
      elevation: 0,
    ),

    // ======================================
    // 12. CHECKBOX THEME
    // ======================================

    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary;
        }
        return AppColors.white;
      }),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
    ),

  );
}
