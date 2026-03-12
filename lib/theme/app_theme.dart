import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Teal palette — matches doctor_app
  static const Color primary = Color(0xFF00BFA5);
  static const Color primaryDark = Color(0xFF008C7A);
  static const Color primaryLight = Color(0xFFB2DFDB);
  static const Color accent = Color(0xFF00E5CC);
  static const Color background = Color(0xFFEEF2F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBg = Color(0xFFF0F4F8);
  static const Color textDark = Color(0xFF2D3748);
  static const Color textMedium = Color(0xFF718096);
  static const Color textLight = Color(0xFFA0AEC0);
  static const Color errorColor = Color(0xFFE53E3E);
  static const Color successColor = Color(0xFF38A169);
  static const Color warningColor = Color(0xFFDD6B20);

  // Legacy aliases so existing code compiles without changes
  static const Color primaryBlue = primary;
  static const Color darkBackground = background;
  static const Color cardBackground = surface;
  static const Color textPrimary = textDark;
  static const Color textSecondary = textMedium;
  static const Color accentColor = accent;

  // Card shadow — matches doctor_app
  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.07),
      offset: const Offset(0, 4),
      blurRadius: 15,
    ),
    BoxShadow(
      color: Colors.white.withOpacity(0.8),
      offset: const Offset(0, -2),
      blurRadius: 6,
    ),
  ];

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        surface: surface,
        background: background,
      ),
      scaffoldBackgroundColor: background,
      cardColor: surface,
      textTheme: GoogleFonts.poppinsTextTheme().copyWith(
        displayLarge: GoogleFonts.poppins(color: textDark, fontWeight: FontWeight.w700, fontSize: 28),
        displayMedium: GoogleFonts.poppins(color: textDark, fontWeight: FontWeight.w700, fontSize: 24),
        displaySmall: GoogleFonts.poppins(color: textDark, fontWeight: FontWeight.w600, fontSize: 20),
        headlineMedium: GoogleFonts.poppins(color: textDark, fontWeight: FontWeight.w600, fontSize: 18),
        headlineSmall: GoogleFonts.poppins(color: textDark, fontWeight: FontWeight.w600, fontSize: 16),
        titleLarge: GoogleFonts.poppins(color: textDark, fontWeight: FontWeight.w600, fontSize: 18),
        titleMedium: GoogleFonts.poppins(color: textDark, fontWeight: FontWeight.w500, fontSize: 15),
        bodyLarge: GoogleFonts.poppins(color: textDark, fontSize: 15),
        bodyMedium: GoogleFonts.poppins(color: textMedium, fontSize: 13),
        bodySmall: GoogleFonts.poppins(color: textLight, fontSize: 12),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.poppins(color: textDark, fontWeight: FontWeight.w600, fontSize: 18),
        iconTheme: const IconThemeData(color: textDark),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: errorColor, width: 1.5),
        ),
        hintStyle: GoogleFonts.poppins(color: textLight, fontSize: 14),
        labelStyle: GoogleFonts.poppins(color: textMedium, fontSize: 14),
        prefixIconColor: textMedium,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primary,
        unselectedItemColor: textMedium,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      dividerColor: Color(0xFFE2E8F0),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: EdgeInsets.zero,
      ),
    );
  }

  // Keep darkTheme as an alias for backward compat in main.dart
  static ThemeData get darkTheme => lightTheme;
}
