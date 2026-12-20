import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../viewmodels/catalog_viewmodel.dart';
import '../../viewmodels/wishlist_viewmodel.dart';
import '../widgets/luxury_product_card.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishIds = context.watch<WishlistViewModel>().ids;
    final products = context
        .watch<CatalogViewModel>()
        .allProducts
        .where((p) => wishIds.contains(p.id))
        .toList();

    return Column(
      children: [
        AppBar(title: const Text('SAVED PIECES')),
        Expanded(
          child: products.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.favorite_border_rounded,
                        size: 52,
                        color: LuxuryTheme.taupe,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Your Atelier Wishlist is empty',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Tap the heart on any piece to save it to Firebase.',
                        style: TextStyle(color: LuxuryTheme.taupe, fontSize: 13),
                      ),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.66,
                  ),
                  itemBuilder: (_, index) =>
                      LuxuryProductCard(product: products[index]),
                ),
        ),
      ],
    );
  }
}
