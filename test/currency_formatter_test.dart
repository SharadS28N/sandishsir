import 'package:classwork/core/utils/currency_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CurrencyFormatter NPR', () {
    test('formats amount in Nepalese Rupees', () {
      expect(CurrencyFormatter.formatNpr(1000), 'Rs.1,000');
      expect(CurrencyFormatter.formatNpr(75000), 'Rs.75,000');
      expect(CurrencyFormatter.formatNpr(3250), 'Rs.3,250');
    });

    test('formats various amounts correctly', () {
      expect(CurrencyFormatter.formatNpr(0), 'Rs.0');
      expect(CurrencyFormatter.formatNpr(99), 'Rs.99');
      expect(CurrencyFormatter.formatNpr(1000000), 'Rs.1,000,000');
    });
  });

  group('CurrencyFormatter USD (backwards compatibility)', () {
    test('still formats in USD', () {
      expect(CurrencyFormatter.formatUsd(100), '\$100');
      expect(CurrencyFormatter.format(100, currency: 'USD'), '\$100');
    });

    test('formats in NPR by default', () {
      expect(CurrencyFormatter.format(100), 'Rs.100');
      expect(CurrencyFormatter.format(100, currency: 'NPR'), 'Rs.100');
    });
  });
}