import 'package:classwork/data/models/promo_code.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PromoCode unit tests', () {
    final nepal50 = PromoCode.sandboxPromos.firstWhere(
      (p) => p.code == 'NEPAL50',
    );
    final himalaya20 = PromoCode.sandboxPromos.firstWhere(
      (p) => p.code == 'HIMALAYA20',
    );

    test('returns 0 when subtotal is below minimum spend', () {
      expect(nepal50.computeDiscount(500), 0);
      expect(himalaya20.computeDiscount(2000), 0);
    });

    test('computes percentage discount correctly', () {
      expect(nepal50.computeDiscount(4000), 2000);
      expect(himalaya20.computeDiscount(5000), 1000);
    });

    test('caps discount at maxDiscount', () {
      expect(nepal50.computeDiscount(10000), nepal50.maxDiscount);
      expect(himalaya20.computeDiscount(20000), himalaya20.maxDiscount);
    });
  });
}
