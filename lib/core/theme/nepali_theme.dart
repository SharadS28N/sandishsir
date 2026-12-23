import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Nepal-inspired cultural palette with traditional colors and modern clarity.
class NepaliTheme {
  NepaliTheme._();

  /// Traditional Nepalese red (Biratna/Red Machha) paired with gold and slate
  static const Color bhrikutiRed = Color(0xFFBE2422);
  static const Color nepaliGold = Color(0xFFC9A84B);
  static const Color deepSlate = Color(0xFF2D3A4B);
  static const Color peaceWhite = Color(0xFFFAFAFA);
  static const Color monasteryGray = Color(0xFF6B7A88);
  static const Color HimalayaBlue = Color(0xFF4A6DA7);
  static const Color border = Color(0xFFDEC8B5);
  static const Color textPrimary = Color(0xFF2D3A4B);
  static const Color textSecondary = Color(0xFF6B7A88);

  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: true);
    final displayText = GoogleFonts.playfairDisplayTextTheme(base.textTheme);
    final bodyText = GoogleFonts.nunitoTextTheme(base.textTheme);

    return base.copyWith(
      scaffoldBackgroundColor: peaceWhite,
      colorScheme: const ColorScheme.light(
        primary: HimalayaBlue,
        onPrimary: peaceWhite,
        secondary: nepaliGold,
        onSecondary: deepSlate,
        surface: peaceWhite,
        onSurface: textPrimary,
        error: bhrikutiRed,
      ),
      textTheme: bodyText.copyWith(
        displayLarge: displayText.displayLarge?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.5,
        ),
        headlineMedium: displayText.headlineMedium?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: displayText.titleLarge?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: peaceWhite,
        foregroundColor: bhrikutiRed,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.nepomukDevanagari(
          color: bhrikutiRed,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      ),
      cardTheme: CardThemeData(
        color: peaceWhite,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: border, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: bhrikutiRed,
          foregroundColor: peaceWhite,
          elevation: 2,
          minimumSize: const Size(0, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.nunito(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            fontSize: 14,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: bhrikutiRed,
          side: const BorderSide(color: bhrikutiRed),
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: peaceWhite,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: HimalayaBlue, width: 1.4),
        ),
        hintStyle: GoogleFonts.nunito(
          color: monasteryGray,
          fontSize: 14,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: peaceWhite,
        selectedColor: HimalayaBlue,
        labelStyle: GoogleFonts.nunito(fontSize: 12, color: HimalayaBlue),
        secondaryLabelStyle: GoogleFonts.nunito(fontSize: 12, color: peaceWhite),
        side: const BorderSide(color: border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}