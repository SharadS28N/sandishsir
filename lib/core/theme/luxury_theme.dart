import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Obsidian & Champagne Gold luxury dark theme inspired by the Amiréole design,
/// adapted for the Himalaya Nepal artisan storefront.
class LuxuryTheme {
  LuxuryTheme._();

  // Core dark luxury palette (matches the attached reference image)
  static const Color obsidian = Color(0xFF0E0E0E);
  static const Color charcoal = Color(0xFF161513);
  static const Color espresso = Color(0xFF1F1D1A);
  static const Color cardDark = Color(0xFF1B1A18);
  static const Color cardElevated = Color(0xFF24221F);
  static const Color border = Color(0xFF2E2B27);
  static const Color borderSoft = Color(0xFF24221F);

  // Champagne gold & warm neutral accents
  static const Color champagneGold = Color(0xFFE2C7A8);
  static const Color deepGold = Color(0xFFC9A982);
  static const Color mutedGold = Color(0xFF8C7A66);

  // Text & light tokens
  static const Color ivory = Color(0xFFF5EFE8);
  static const Color warmCream = Color(0xFFD9D1C7);
  static const Color taupe = Color(0xFF8E877E);

  // Semantic accents
  static const Color crimson = Color(0xFFC84B4B);
  static const Color emerald = Color(0xFF5FA67F);
  static const Color cardSurface = cardDark;

  static ThemeData get darkTheme => lightTheme;

  static ThemeData get lightTheme {
    final base = ThemeData.dark(useMaterial3: true);
    final displayText = GoogleFonts.cormorantGaramondTextTheme(base.textTheme);
    final bodyText = GoogleFonts.dmSansTextTheme(base.textTheme);

    return base.copyWith(
      scaffoldBackgroundColor: obsidian,
      colorScheme: const ColorScheme.dark(
        primary: champagneGold,
        onPrimary: obsidian,
        secondary: deepGold,
        onSecondary: obsidian,
        surface: cardDark,
        onSurface: ivory,
        error: crimson,
      ),
      textTheme: bodyText.apply(bodyColor: ivory, displayColor: champagneGold).copyWith(
        displayLarge: GoogleFonts.dmSans(
          color: champagneGold,
          fontSize: 44,
          fontWeight: FontWeight.w200,
          letterSpacing: -1.0,
          height: 1.05,
        ),
        displayMedium: GoogleFonts.dmSans(
          color: champagneGold,
          fontSize: 38,
          fontWeight: FontWeight.w200,
          letterSpacing: -0.8,
          height: 1.05,
        ),
        headlineMedium: displayText.headlineMedium?.copyWith(
          color: champagneGold,
          fontWeight: FontWeight.w400,
        ),
        titleLarge: GoogleFonts.dmSans(
          color: ivory,
          fontSize: 18,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.2,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: obsidian,
        foregroundColor: ivory,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.dmSans(
          color: ivory,
          fontSize: 15,
          fontWeight: FontWeight.w400,
          letterSpacing: 1.6,
        ),
        iconTheme: const IconThemeData(color: ivory, size: 22),
      ),
      cardTheme: CardThemeData(
        color: cardDark,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: border),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: champagneGold,
          foregroundColor: obsidian,
          elevation: 0,
          minimumSize: const Size(0, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          textStyle: GoogleFonts.dmSans(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
            fontSize: 13.5,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: champagneGold,
          side: const BorderSide(color: border),
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: champagneGold,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardDark,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: const TextStyle(color: taupe, fontSize: 13.5),
        labelStyle: const TextStyle(color: taupe),
        prefixIconColor: taupe,
        suffixIconColor: taupe,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: champagneGold, width: 1.2),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: cardDark,
        selectedColor: champagneGold,
        labelStyle: GoogleFonts.dmSans(fontSize: 12, color: warmCream),
        secondaryLabelStyle: GoogleFonts.dmSans(
          fontSize: 12,
          color: obsidian,
          fontWeight: FontWeight.w600,
        ),
        side: const BorderSide(color: border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      dividerTheme: const DividerThemeData(color: border, thickness: 1),
      dialogTheme: DialogThemeData(
        backgroundColor: charcoal,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: border),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: cardElevated,
        contentTextStyle: const TextStyle(color: ivory),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: border),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: obsidian,
        indicatorColor: cardElevated,
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return GoogleFonts.dmSans(
            fontSize: 11,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? champagneGold : taupe,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? champagneGold : taupe,
            size: 22,
          );
        }),
      ),
    );
  }
}
