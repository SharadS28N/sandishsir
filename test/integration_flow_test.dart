import 'package:classwork/data/repositories/address_repository.dart';
import 'package:classwork/data/repositories/cart_repository.dart';
import 'package:classwork/data/repositories/catalog_repository.dart';
import 'package:classwork/data/repositories/order_repository.dart';
import 'package:classwork/data/repositories/wishlist_repository.dart';
import 'package:classwork/viewmodels/cart_viewmodel.dart';
import 'package:classwork/viewmodels/catalog_viewmodel.dart';
import 'package:classwork/viewmodels/order_viewmodel.dart';
import 'package:classwork/viewmodels/wishlist_viewmodel.dart';
import 'package:classwork/views/cart/cart_screen.dart';
import 'package:classwork/views/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

/// End-to-end integration test simulating a full Nepali shopper journey:
/// Discover -> Product Detail -> Buy -> Cart -> Increment Qty -> Promo -> Checkout -> Orders
void main() {
  testWidgets('Full e-commerce flow in NPR (no Firebase needed)', (tester) async {
    final catalogVm = CatalogViewModel(FirestoreCatalogRepository());
    final cartVm = CartViewModel(FirestoreCartRepository())
      ..bindUser('local-e2e-user');
    final wishlistVm = WishlistViewModel(FirestoreWishlistRepository())
      ..bindUser('local-e2e-user');
    final orderVm = OrderViewModel(
      FirestoreOrderRepository(),
      FirestoreAddressRepository(),
    )..bindUser('local-e2e-user');

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: catalogVm),
          ChangeNotifierProvider.value(value: cartVm),
          ChangeNotifierProvider.value(value: wishlistVm),
          ChangeNotifierProvider.value(value: orderVm),
        ],
        child: MaterialApp(
          theme: ThemeData.dark(useMaterial3: true),
          home: Builder(
            builder: (ctx) => Scaffold(
              body: HomeScreen(
                onBrowseCollections: () {},
                onOpenCart: () {
                  Navigator.of(ctx).push(
                    MaterialPageRoute<void>(
                      builder: (_) => Scaffold(
                        body: CartScreen(onBack: () => Navigator.pop(ctx)),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    // 1. User sees the Discover screen with Patan Brass Lantern
    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Patan Brass Lantern'), findsWidgets);

    // 2. Tap Patan Brass Lantern to open Product Detail screen
    await tester.tap(find.text('Patan Brass Lantern').first);
    await tester.pumpAndSettle();

    expect(find.text('Buy'), findsOneWidget);
    expect(find.text('Rs. 4,850'), findsOneWidget);

    // 3. Tap circular Buy button to add to cart
    await tester.tap(find.text('Buy'));
    await tester.pumpAndSettle();
    expect(cartVm.totalCount, 1);

    // 4. Open Cart via shopping bag icon in header
    await tester.tap(find.byIcon(Icons.shopping_bag_outlined).first);
    await tester.pumpAndSettle();

    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('1 item awaiting checkout'), findsOneWidget);
    expect(find.text('Patan Brass Lantern'), findsOneWidget);

    // 5. Increment quantity to 2 (total becomes Rs. 9,700 -> Free shipping!)
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(cartVm.totalCount, 2);
    expect(cartVm.subtotal, 9700);
    expect(cartVm.shippingFee, 0);

    // 6. Tap Order pill button to navigate to CheckoutScreen
    await tester.tap(find.text('Order'));
    await tester.pumpAndSettle();

    expect(find.text('CHECKOUT'), findsOneWidget);
    expect(find.text('eSewa Digital Wallet (Test Sandbox)'), findsOneWidget);
    expect(find.text('Khalti Digital Wallet (Test Sandbox)'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Grand Total: Rs. 9,700'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Grand Total: Rs. 9,700'), findsOneWidget);

    // 7. Place order and confirm navigation to OrdersScreen
    await tester.tap(find.text('PLACE ORDER'));
    await tester.pumpAndSettle();

    expect(find.text('ORDERS & TRACKING'), findsOneWidget);
    expect(cartVm.items, isEmpty);
    expect(orderVm.orders.length, 1);
    expect(orderVm.orders.first.total, 9700);

    catalogVm.dispose();
    cartVm.dispose();
    wishlistVm.dispose();
    orderVm.dispose();
  });
}
