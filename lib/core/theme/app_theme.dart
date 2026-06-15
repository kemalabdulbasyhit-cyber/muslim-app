import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // ── Color Palette ──────────────────────────────────────────
  static const Color primaryGreen = Color(0xFF2E7D32);
  static const Color primaryGreenLight = Color(0xFF4CAF50);
  static const Color primaryGreenDark = Color(0xFF1B5E20);
  static const Color accentGold = Color(0xFFFFD700);
  static const Color accentGoldLight = Color(0xFFFFF176);

  // Dark palette
  static const Color darkBg = Color(0xFF0A0F0D);
  static const Color darkSurface = Color(0xFF111A14);
  static const Color darkCard = Color(0xFF1A2E1E);
  static const Color darkCardHover = Color(0xFF1F3823);
  static const Color darkDivider = Color(0xFF1E3320);
  static const Color darkText = Color(0xFFE8F5E9);
  static const Color darkTextMuted = Color(0xFF81C784);
  static const Color darkTextSubtle = Color(0xFF4CAF50);

  // ── Dark Theme ──────────────────────────────────────────────
  static ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: darkBg,
      colorScheme: const ColorScheme.dark(
        primary: primaryGreenLight,
        secondary: accentGold,
        surface: darkSurface,
        onPrimary: Colors.white,
        onSecondary: Colors.black,
        onSurface: darkText,
        tertiary: accentGoldLight,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: darkSurface,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: primaryGreenLight),
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: darkText,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: darkSurface,
        selectedItemColor: primaryGreenLight,
        unselectedItemColor: Color(0xFF4E6B52),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: darkDivider, width: 1),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: darkDivider,
        thickness: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: darkDivider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: darkDivider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryGreenLight, width: 2),
        ),
        hintStyle: GoogleFonts.poppins(
          color: const Color(0xFF4E6B52),
          fontSize: 14,
        ),
        prefixIconColor: primaryGreenLight,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).copyWith(
        bodyLarge: GoogleFonts.poppins(color: darkText),
        bodyMedium: GoogleFonts.poppins(color: darkText),
        bodySmall: GoogleFonts.poppins(color: darkTextMuted),
        titleLarge:
            GoogleFonts.poppins(color: darkText, fontWeight: FontWeight.w700),
        titleMedium:
            GoogleFonts.poppins(color: darkText, fontWeight: FontWeight.w600),
        titleSmall: GoogleFonts.poppins(
            color: darkTextMuted, fontWeight: FontWeight.w500),
        labelLarge:
            GoogleFonts.poppins(color: primaryGreenLight, fontSize: 14),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: primaryGreenLight,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: darkCard,
        contentTextStyle: GoogleFonts.poppins(color: darkText, fontSize: 14),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ── Text Styles ─────────────────────────────────────────────
  static TextStyle arabicStyle({
    double fontSize = 24,
    Color color = darkText,
    FontWeight fontWeight = FontWeight.normal,
  }) {
    return GoogleFonts.amiri(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: 2.0,
    );
  }

  static TextStyle latinStyle({
    double fontSize = 14,
    Color color = darkTextMuted,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize,
      color: color,
      fontStyle: FontStyle.italic,
      height: 1.6,
    );
  }
}
