import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Heybotti design system — pure black, teal accent, dark gray surfaces.
class AppColors {
  AppColors._();

  // Core
  static const Color background = Color(0xFF050505);
  static const Color surface = Color(0xFF1A1A1A);
  static const Color primary = Color(0xFF2DD4BF); // teal accent
  static const Color onPrimary = Color(0xFF000000); // black text on teal

  // Text
  static const Color text = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textLight = Color(0xFF9CA3AF);

  // Surfaces & borders
  static const Color card = Color(0xFF1A1A1A);
  static const Color cardSurface = Color(0xFF1A1A1A);
  static const Color inputFill = Color(0xFF1A1A1A);
  static const Color border = Color(0xFF2A2A2A);

  // Legacy aliases
  static const Color primaryDark = Color(0xFF050505);
  static const Color primaryLight = Color(0xFF1A1A1A);
  static const Color accent = Color(0xFF2DD4BF);
  static const Color accentDark = Color(0xFF26B8A6);
  static const Color teal = Color(0xFF2DD4BF);
  static const Color backgroundSecondary = Color(0xFF1A1A1A);
  static const Color surfaceGreen = Color(0xFF050505);
  static const Color gradientStart = Color(0xFF050505);
  static const Color gradientEnd = Color(0xFF050505);
  static const Color onAccentDark = Color(0xFF000000);

  // Semantic
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
}

/// Consistent border radius (16px).
class AppRadius {
  AppRadius._();

  static const double radius = 16;
  static const BorderRadius all = BorderRadius.all(Radius.circular(radius));
}

/// Reusable spacing constants for consistent layout.
class AppSpacing {
  AppSpacing._();

  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space20 = 20;
  static const double space24 = 24;
  static const double space28 = 28;
  static const double space32 = 32;
  static const double space40 = 40;
  static const double space48 = 48;

  static const EdgeInsets screenHorizontal =
      EdgeInsets.symmetric(horizontal: 24);
  static const EdgeInsets screenAll = EdgeInsets.all(24);
  static const EdgeInsets cardPadding = EdgeInsets.all(20);
  static const EdgeInsets inputPadding =
      EdgeInsets.symmetric(horizontal: 16, vertical: 14);
  static const EdgeInsets buttonPaddingV =
      EdgeInsets.symmetric(vertical: 16);
  static const EdgeInsets signOutButtonPadding =
      EdgeInsets.symmetric(vertical: 12, horizontal: 20);
}

/// Global Heybotti theme — Flutter 3.38+ compatible
ThemeData get appTheme {
  const Color teal = AppColors.primary;
  const Color black = AppColors.background;
  const Color white = AppColors.text;
  const Color secondaryGray = AppColors.textSecondary;
  const Color surfaceDark = AppColors.surface;

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: black,
    fontFamily: null,

    colorScheme: const ColorScheme.dark(
      primary: teal,
      onPrimary: black,
      secondary: teal,
      onSecondary: black,
      surface: black,
      onSurface: white,
      onSurfaceVariant: secondaryGray,
      outline: AppColors.border,
      error: AppColors.error,
      onError: white,
    ),

    splashColor: teal.withOpacity(0.2),
    highlightColor: teal.withOpacity(0.15),
    focusColor: teal.withOpacity(0.2),

    appBarTheme: const AppBarTheme(
      backgroundColor: black,
      foregroundColor: white,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.light,
    ),

    /// ✅ FIXED: CardThemeData (Flutter ≥3.30)
    cardTheme: CardThemeData(
      color: surfaceDark,
      elevation: 2,
      shadowColor: black,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.all),
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: teal,
        foregroundColor: black,
        elevation: 0,
        padding:
            const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all),
      ),
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: teal,
        foregroundColor: black,
        elevation: 0,
        padding:
            const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: teal,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: teal,
        side: const BorderSide(color: teal),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceDark,
      contentPadding: AppSpacing.inputPadding,
      border: OutlineInputBorder(borderRadius: AppRadius.all),
      enabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.all,
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.all,
        borderSide: const BorderSide(color: teal, width: 1.5),
      ),
      hintStyle: const TextStyle(color: secondaryGray),
      labelStyle: const TextStyle(color: secondaryGray),
      floatingLabelStyle: const TextStyle(color: teal),
    ),

    textSelectionTheme: TextSelectionThemeData(
      cursorColor: teal,
      selectionColor: teal.withOpacity(0.25),
      selectionHandleColor: teal,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: black,
      selectedItemColor: white,
      unselectedItemColor: secondaryGray,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),

    iconTheme: const IconThemeData(color: white, size: 24),

    dividerTheme:
        const DividerThemeData(color: AppColors.border, thickness: 1),
  );
}