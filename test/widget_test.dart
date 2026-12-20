import 'package:classwork/data/models/promo_code.dart';
import 'package:classwork/data/repositories/cart_repository.dart';
import 'package:classwork/data/repositories/catalog_repository.dart';
import 'package:classwork/data/services/catalog_seed_data.dart';
import 'package:classwork/viewmodels/cart_viewmodel.dart';
import 'package:classwork/viewmodels/catalog_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Maison Aurèle MVVM ViewModels', () {
    test('CatalogViewModel filters by category, flash deals, and search', () {
      final vm = CatalogViewModel(FirestoreCatalogRepository());
      expect(vm.allProducts.length, CatalogSeedData.products.length);

      vm.setCategory('Leather Goods');
      expect(
        vm.filteredProducts.every((p) => p.category == 'Leather Goods'),
        isTrue,
      );

      vm.setCategory('All');
      vm.toggleFlashDealsOnly(true);
      expect(vm.filteredProducts.every((p) => p.isFlashDeal), isTrue);

      vm.resetFilters();
      vm.setSearchQuery('Tambour');
      expect(vm.filteredProducts.length, 1);
      expect(vm.filteredProducts.first.brand, 'HORLOGERIE GENÈVE');

      vm.dispose();
    });

    test('CartViewModel adds items, applies promo code, and computes totals', () async {
      final cart = CartViewModel(FirestoreCartRepository());
      cart.bindUser('local-unit-test');

      final product = CatalogSeedData.products.first; // $4,250
      await cart.addToBag(product, size: 'MM', color: 'Obsidian Noir');
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(cart.totalCount, 1);
      expect(cart.subtotal, 4250);
      expect(cart.shippingFee, 0); // Free over $1,000

      final applied = cart.applyPromoCode('TEST50');
      expect(applied, isTrue);
      expect(
        cart.promoDiscount,
        PromoCode.sandboxPromos
            .firstWhere((p) => p.code == 'TEST50')
            .maxDiscount,
      );
      expect(cart.grandTotal, 4250 - 1500);

      cart.dispose();
    });
  });
}
