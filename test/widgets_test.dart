import 'package:classwork/data/repositories/cart_repository.dart';
import 'package:classwork/data/repositories/catalog_repository.dart';
import 'package:classwork/data/repositories/wishlist_repository.dart';
import 'package:classwork/data/services/catalog_seed_data.dart';
import 'package:classwork/viewmodels/cart_viewmodel.dart';
import 'package:classwork/viewmodels/catalog_viewmodel.dart';
import 'package:classwork/viewmodels/wishlist_viewmodel.dart';
import 'package:classwork/views/cart/cart_screen.dart';
import 'package:classwork/views/home/home_screen.dart';
import 'package:classwork/views/widgets/luxury_product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

Widget _wrapWithProviders(
  Widget child, {
  CatalogViewModel? catalog,
  CartViewModel? cart,
  WishlistViewModel? wishlist,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create: (_) => catalog ?? CatalogViewModel(FirestoreCatalogRepository()),
      ),
      ChangeNotifierProvider(
        create: (_) => cart ?? CartViewModel(FirestoreCartRepository()),
      ),
      ChangeNotifierProvider(
        create: (_) =>
            wishlist ?? WishlistViewModel(FirestoreWishlistRepository()),
      ),
    ],
    child: MaterialApp(
      theme: ThemeData.dark(useMaterial3: true),
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  testWidgets('AtelierHeader renders brand name and cart badge count', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AtelierHeader(cartCount: 3, brandName: 'Himalaya'),
        ),
      ),
    );

    expect(find.text('Himalaya'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.byIcon(Icons.shopping_bag_outlined), findsOneWidget);
  });

  testWidgets('LuxuryProductCard shows Nepali product title and NPR price', (tester) async {
    final product = CatalogSeedData.products.first;
    final wishlist = WishlistViewModel(FirestoreWishlistRepository())
      ..bindUser('local-widget-test');

    await tester.pumpWidget(
      _wrapWithProviders(
        SizedBox(
          width: 180,
          height: 280,
          child: LuxuryProductCard(product: product),
        ),
        wishlist: wishlist,
      ),
    );
    await tester.pump();

    expect(find.text('Patan Brass Lantern'), findsOneWidget);
    expect(find.text('Rs. 4,850'), findsOneWidget);
    expect(find.text('HIMALAYA ATELIER'), findsOneWidget);

    // Toggle wishlist heart icon
    await tester.tap(find.byIcon(Icons.favorite_border_rounded));
    await tester.pump(const Duration(milliseconds: 50));
    expect(wishlist.isSaved(product.id), isTrue);
  });

  testWidgets('HomeScreen displays Discover headline and Nepali features', (tester) async {
    await tester.pumpWidget(
      _wrapWithProviders(
        HomeScreen(onBrowseCollections: () {}),
      ),
    );
    await tester.pump();

    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('New Collection  •  Crafted in Nepal'), findsOneWidget);
    expect(find.text('Warm Glow'), findsOneWidget);
    expect(find.text('Nepali Craft'), findsOneWidget);
    expect(find.text('Patan Brass Lantern'), findsWidgets);
  });

  testWidgets('CartScreen displays empty state then updates with item', (tester) async {
    final cart = CartViewModel(FirestoreCartRepository())
      ..bindUser('local-cart-widget-test');

    await tester.pumpWidget(
      _wrapWithProviders(const CartScreen(), cart: cart),
    );
    await tester.pump();

    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('Your Cart is empty'), findsOneWidget);

    await cart.addToBag(
      CatalogSeedData.products.first,
      size: 'Medium',
      color: 'Obsidian Brass',
    );
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text('1 item awaiting checkout'), findsOneWidget);
    expect(find.text('Patan Brass Lantern'), findsOneWidget);
    expect(find.text('Order'), findsOneWidget);
  });
}
