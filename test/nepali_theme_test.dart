import 'package:classwork/core/theme/nepali_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NepaliTheme constants', () {
    test('has correct red color', () {
      expect(NepaliTheme.bhrikutiRed.value, 0xFFBE2422);
    });

    test('has correct gold color', () {
      expect(NepaliTheme.nepaliGold.value, 0xFFC9A84B);
    });

    test('has correct slate color', () {
      expect(NepaliTheme.deepSlate.value, 0xFF2D3A4B);
    });

    test('has correct white color', () {
      expect(NepaliTheme.peaceWhite.value, 0xFFFAFAFA);
    });

    test('has correct blue color', () {
      expect(NepaliTheme.HimalayaBlue.value, 0xFF4A6DA7);
    });

    test('has correct border color', () {
      expect(NepaliTheme.border.value, 0xFFDEC8B5);
    });

    test('has correct text colors', () {
      expect(NepaliTheme.textPrimary.value, 0xFF2D3A4B);
      expect(NepaliTheme.textSecondary.value, 0xFF6B7A88);
    });
  });

  group('NepaliTheme lightTheme', () {
    test('creates a ThemeData instance', () {
      final theme = NepaliTheme.lightTheme;
      expect(theme, isA<ThemeData>());
      expect(theme.scaffoldBackgroundColor, const Color(0xFFFFFafa));
    });

    test('colorScheme has correct primary', () {
      final theme = NepaliTheme.lightTheme;
      expect(theme.colorScheme.primary, const Color(0xFF4A6DA7));
    });

    test('colorScheme has correct secondary', () {
      final theme = NepaliTheme.lightTheme;
      expect(theme.colorScheme.secondary, const Color(0xFFC9A84B));
    });

    test('colorScheme has correct error', () {
      final theme = NepaliTheme.lightTheme;
      expect(theme.colorScheme.error, const Color(0xFFBE2422));
    });
  });
}