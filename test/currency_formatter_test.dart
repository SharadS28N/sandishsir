import 'package:classwork/core/utils/currency_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CurrencyFormatter (NPR)', () {
    test('formats whole NPR amounts with Rs. prefix', () {
      expect(CurrencyFormatter.formatNpr(0), 'Rs. 0');
      expect(CurrencyFormatter.formatNpr(99), 'Rs. 99');
      expect(CurrencyFormatter.formatNpr(1000), 'Rs. 1,000');
      expect(CurrencyFormatter.formatNpr(3250), 'Rs. 3,250');
      expect(CurrencyFormatter.formatNpr(75000), 'Rs. 75,000');
      expect(CurrencyFormatter.formatNpr(1000000), 'Rs. 1,000,000');
    });

    test('formats NPR amounts with decimals', () {
      expect(CurrencyFormatter.formatNprWithDecimals(4850), 'Rs. 4,850.00');
      expect(CurrencyFormatter.formatNprWithDecimals(125.5), 'Rs. 125.50');
    });

    test('splitNpr separates whole and decimal portions cleanly', () {
      final parts = CurrencyFormatter.splitNpr(4850);
      expect(parts.whole, 'Rs. 4,850');
      expect(parts.fraction, '.00');
    });

    test('format() always defaults to NPR', () {
      expect(CurrencyFormatter.format(500), 'Rs. 500');
      expect(CurrencyFormatter.format(500, currency: 'NPR'), 'Rs. 500');
    });

    test('discountPercent calculates integer percentage safely', () {
      expect(CurrencyFormatter.discountPercent(750, 1000), 25);
      expect(CurrencyFormatter.discountPercent(1000, 1000), 0);
      expect(CurrencyFormatter.discountPercent(1200, 1000), 0);
      expect(CurrencyFormatter.discountPercent(500, 0), 0);
    });
  });
}
