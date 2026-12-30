import 'package:classwork/core/theme/nepali_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NepaliTheme constants', () {
    test('has correct red color', () {
      expect(NepaliTheme.bhrikutiRed.red, 0xBE);
      expect(NepaliTheme.bhrikutiRed.green, 0x24);
      expect(NepaliTheme.bhrikutiRed.blue, 0x22);
    });

    test('has correct gold color', () {
      expect(NepaliTheme.nepaliGold.red, 0xC9);
      expect(NepaliTheme.nepaliGold.green, 0xA8);
      expect(NepaliTheme.nepaliGold.blue, 0x4B);
    });

    test('has correct slate color', () {
      expect(NepaliTheme.deepSlate.red, 0x2D);
      expect(NepaliTheme.deepSlate.green, 0x3A);
      expect(NepaliTheme.deepSlate.blue, 0x4B);
    });

    test('has correct white color', () {
      expect(NepaliTheme.peaceWhite.red, 0xFF);
      expect(NepaliTheme.peaceWhite.green, 0xFA);
      expect(NepaliTheme.peaceWhite.blue, 0xFA);
    });

    test('has correct blue color', () {
      expect(NepaliTheme.himalayaBlue.red, 0x4A);
      expect(NepaliTheme.himalayaBlue.green, 0x6D);
      expect(NepaliTheme.himalayaBlue.blue, 0xA7);
    });

    test('has correct border color', () {
      expect(NepaliTheme.border.red, 0xDE);
      expect(NepaliTheme.border.green, 0xC8);
      expect(NepaliTheme.border.blue, 0xB5);
    });

    test('has correct text colors', () {
      final red1 = NepaliTheme.textPrimary.red;
      final green1 = NepaliTheme.textPrimary.green;
      final blue1 = NepaliTheme.textPrimary.blue;
      expect(red1, 0x2D);
      expect(green1, 0x3A);
      expect(blue1, 0x4B);

      final red2 = NepaliTheme.textSecondary.red;
      final green2 = NepaliTheme.textSecondary.green;
      final blue2 = NepaliTheme.textSecondary.blue;
      expect(red2, 0x6B);
      expect(green2, 0x7A);
      expect(blue2, 0x88);
    });
  });

  group('NepaliTheme lightTheme', () {
    test('creates a ThemeData instance', () {
      final theme = NepaliTheme.lightTheme;
      expect(theme, isA<ThemeData>());
      expect(theme.scaffoldBackgroundColor, const Color(0xFFFFFafa).red,);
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