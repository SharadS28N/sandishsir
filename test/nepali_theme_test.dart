import 'package:classwork/core/theme/luxury_theme.dart';
import 'package:classwork/core/theme/nepali_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NepaliTheme constants', () {
    test('has correct red color', () {
      expect(NepaliTheme.bhrikutiRed, const Color(0xFFBE2422));
    });

    test('has correct gold color', () {
      expect(NepaliTheme.nepaliGold, const Color(0xFFC9A84B));
    });

    test('has correct slate color', () {
      expect(NepaliTheme.deepSlate, const Color(0xFF2D3A4B));
    });

    test('has correct white color', () {
      expect(NepaliTheme.peaceWhite, const Color(0xFFFAFAFA));
    });

    test('has correct blue color', () {
      expect(NepaliTheme.himalayaBlue, const Color(0xFF4A6DA7));
    });

    test('has correct border color', () {
      expect(NepaliTheme.border, const Color(0xFFDEC8B5));
    });

    test('has correct text colors', () {
      expect(NepaliTheme.textPrimary, const Color(0xFF2D3A4B));
      expect(NepaliTheme.textSecondary, const Color(0xFF6B7A88));
    });
  });

  group('LuxuryTheme dark obsidian & champagne palette', () {
    test('defines dark matte obsidian background and champagne gold accent', () {
      expect(LuxuryTheme.obsidian, const Color(0xFF0E0E0E));
      expect(LuxuryTheme.cardDark, const Color(0xFF1B1A18));
      expect(LuxuryTheme.champagneGold, const Color(0xFFE2C7A8));
      expect(LuxuryTheme.ivory, const Color(0xFFF5EFE8));
      expect(LuxuryTheme.border, const Color(0xFF2E2B27));
    });
  });
}
