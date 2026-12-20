import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Louis Vuitton-inspired luxury fashion palette paired with clean
/// e-commerce clarity for catalog, pricing, and testing indicators.
class LuxuryTheme {
  LuxuryTheme._();

  static const Color obsidian = Color(0xFF14110F);
  static const Color espresso = Color(0xFF2B2118);
  static const Color ivory = Color(0xFFFAF8F5);
  static const Color warmCream = Color(0xFFF3EFE8);
  static const Color champagneGold = Color(0xFFC5A059);
  static const Color deepGold = Color(0xFF9C7A3C);
  static const Color taupe = Color(0xFF7A7167);
  static const Color border = Color(0xFFE5DFD5);
  static const Color crimson = Color(0xFF9E2A2B);
  static const Color emerald = Color(0xFF1F6E4A);
  static const Color cardSurface = Colors.white;

  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: true);
    final displayText = GoogleFonts.playfairDisplayTextTheme(base.textTheme);
    final bodyText = GoogleFonts.dmSansTextTheme(base.textTheme);

    return base.copyWith(
      scaffoldBackgroundColor: ivory,
      colorScheme: const ColorScheme.light(
        primary: obsidian,
        onPrimary: ivory,
        secondary: champagneGold,
        onSecondary: obsidian,
        surface: cardSurface,
        onSurface: obsidian,
        error: crimson,
      ),
      textTheme: bodyText.copyWith(
        displayLarge: displayText.displayLarge?.copyWith(
          color: obsidian,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.5,
        ),
        headlineMedium: displayText.headlineMedium?.copyWith(
          color: obsidian,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: displayText.titleLarge?.copyWith(
          color: obsidian,
          fontWeight: FontWeight.w600,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: ivory,
        foregroundColor: obsidian,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.playfairDisplay(
          color: obsidian,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: border),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: obsidian,
          foregroundColor: ivory,
          elevation: 0,
          minimumSize: const Size(0, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: GoogleFonts.dmSans(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
            fontSize: 14,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: obsidian,
          side: const BorderSide(color: obsidian),
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: obsidian, width: 1.4),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: warmCream,
        selectedColor: obsidian,
        labelStyle: GoogleFonts.dmSans(fontSize: 12, color: obsidian),
        secondaryLabelStyle: GoogleFonts.dmSans(fontSize: 12, color: ivory),
        side: const BorderSide(color: border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
