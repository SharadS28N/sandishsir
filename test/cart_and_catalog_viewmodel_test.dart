import 'package:classwork/data/repositories/cart_repository.dart';
import 'package:classwork/data/repositories/catalog_repository.dart';
import 'package:classwork/data/services/catalog_seed_data.dart';
import 'package:classwork/viewmodels/cart_viewmodel.dart';
import 'package:classwork/viewmodels/catalog_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CartViewModel comprehensive tests', () {
    late CartViewModel cart;

    setUp(() {
      cart = CartViewModel(FirestoreCartRepository());
      cart.bindUser('local-cart-test');
    });

    tearDown(() {
      cart.dispose();
    });

    test('starts empty with zero totals and zero shipping', () {
      expect(cart.items, isEmpty);
      expect(cart.totalCount, 0);
      expect(cart.subtotal, 0);
      expect(cart.shippingFee, 0);
      expect(cart.grandTotal, 0);
    });

    test('gives free shipping when subtotal is Rs. 5,000 or above', () async {
      final shawl = CatalogSeedData.products
          .firstWhere((p) => p.id == 'pashmina_shawl_1'); // Rs. 6,500
      await cart.addToBag(shawl, size: 'One Size', color: 'Sand Ivory');
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(cart.subtotal, 6500);
      expect(cart.shippingFee, 0);
      expect(cart.grandTotal, 6500);
    });

    test('charges Rs. 150 shipping below Rs. 5,000', () async {
      final flags = CatalogSeedData.products
          .firstWhere((p) => p.id == 'prayer_flags'); // Rs. 950
      await cart.addToBag(flags, size: '2m', color: '5 Traditional Colors');
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(cart.subtotal, 950);
      expect(cart.shippingFee, 150);
      expect(cart.grandTotal, 1100);
    });

    test('rejects invalid promo code and sets promoError', () {
      final ok = cart.applyPromoCode('BADCODE');
      expect(ok, isFalse);
      expect(cart.promoError, isNotNull);
      expect(cart.appliedPromo, isNull);
    });

    test('rejects promo code when subtotal is below minimum spend', () async {
      final flags = CatalogSeedData.products
          .firstWhere((p) => p.id == 'prayer_flags'); // Rs. 950
      await cart.addToBag(flags, size: '2m', color: '5 Traditional Colors');
      await Future<void>.delayed(const Duration(milliseconds: 20));

      final ok = cart.applyPromoCode('HIMALAYA20'); // minSpend Rs. 2,500
      expect(ok, isFalse);
      expect(cart.promoError, contains('Rs. 2500'));
    });

    test('updates quantity, removes item, and clears cart', () async {
      final bowl = CatalogSeedData.products
          .firstWhere((p) => p.id == 'singing_bowl'); // Rs. 4,200
      await cart.addToBag(bowl, size: '15cm', color: 'Antique Bronze');
      await Future<void>.delayed(const Duration(milliseconds: 20));

      final id = cart.items.first.id;
      await cart.updateQuantity(id, 3);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(cart.totalCount, 3);
      expect(cart.subtotal, 12600);

      await cart.updateQuantity(id, 0);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(cart.items, isEmpty);

      await cart.addToBag(bowl, size: '15cm', color: 'Antique Bronze');
      await Future<void>.delayed(const Duration(milliseconds: 20));
      await cart.clear();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(cart.items, isEmpty);
      expect(cart.appliedPromo, isNull);
    });
  });

  group('CatalogViewModel sorting & brand filter tests', () {
    test('sorts products by price low-to-high and high-to-low', () {
      final vm = CatalogViewModel(FirestoreCatalogRepository());

      vm.setSort(CatalogSort.priceLowHigh);
      final lowFirst = vm.filteredProducts;
      expect(lowFirst.first.price <= lowFirst.last.price, isTrue);

      vm.setSort(CatalogSort.priceHighLow);
      final highFirst = vm.filteredProducts;
      expect(highFirst.first.price >= highFirst.last.price, isTrue);

      vm.dispose();
    });

    test('filters by brand and resets cleanly', () {
      final vm = CatalogViewModel(FirestoreCatalogRepository());

      vm.setBrand('BOUDHA ARTISANS');
      expect(vm.filteredProducts.length, 1);
      expect(vm.filteredProducts.first.id, 'singing_bowl');

      vm.resetFilters();
      expect(vm.filteredProducts.length, CatalogSeedData.products.length);

      vm.dispose();
    });
  });
}
