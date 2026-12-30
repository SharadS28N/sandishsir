import 'package:classwork/data/models/promo_code.dart';
import 'package:classwork/data/repositories/cart_repository.dart';
import 'package:classwork/data/repositories/catalog_repository.dart';
import 'package:classwork/data/services/catalog_seed_data.dart';
import 'package:classwork/viewmodels/cart_viewmodel.dart';
import 'package:classwork/viewmodels/catalog_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Himalaya Atelier MVVM ViewModels', () {
    test('CatalogViewModel filters by category, flash deals, and search', () {
      final vm = CatalogViewModel(FirestoreCatalogRepository());
      expect(vm.allProducts.length, CatalogSeedData.products.length);

      vm.setCategory('Lamps & Brass');
      expect(
        vm.filteredProducts.every((p) => p.category == 'Lamps & Brass'),
        isTrue,
      );

      vm.setCategory('All');
      vm.toggleFlashDealsOnly(true);
      expect(vm.filteredProducts.every((p) => p.isFlashDeal), isTrue);

      vm.resetFilters();
      vm.setSearchQuery('Patan Brass');
      expect(vm.filteredProducts.length, 1);
      expect(vm.filteredProducts.first.title, 'Patan Brass Lantern');

      vm.dispose();
    });

    test('CartViewModel adds items, applies NEPAL50 promo, and computes NPR totals', () async {
      final cart = CartViewModel(FirestoreCartRepository());
      cart.bindUser('local-unit-test');

      final lamp = CatalogSeedData.products.first; // Rs. 4,850
      await cart.addToBag(lamp, size: 'Medium', color: 'Obsidian Brass');
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(cart.totalCount, 1);
      expect(cart.subtotal, 4850);
      expect(cart.shippingFee, 150); // Under Rs. 5,000 free shipping threshold

      final applied = cart.applyPromoCode('NEPAL50');
      expect(applied, isTrue);
      final expectedDiscount = PromoCode.sandboxPromos
          .firstWhere((p) => p.code == 'NEPAL50')
          .computeDiscount(4850);
      expect(cart.promoDiscount, expectedDiscount);
      expect(cart.grandTotal, 4850 - expectedDiscount + 150);

      cart.dispose();
    });
  });
}
