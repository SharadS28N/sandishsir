import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../data/services/catalog_seed_data.dart';
import '../../viewmodels/catalog_viewmodel.dart';
import '../catalog/product_detail_screen.dart';
import '../widgets/luxury_product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onBrowseCollections});

  final VoidCallback onBrowseCollections;

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogViewModel>();
    final featured = catalog.featuredProducts;
    final flashDeals = catalog.flashDeals;

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          title: const Text('MAISON AURÈLE'),
          actions: [
            IconButton(
              tooltip: 'Search Collections',
              onPressed: onBrowseCollections,
              icon: const Icon(Icons.search_rounded),
            ),
          ],
        ),
        // Amazon-style quick delivery & promo strip
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: LuxuryTheme.warmCream,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: LuxuryTheme.border),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.local_shipping_outlined,
                  size: 18,
                  color: LuxuryTheme.espresso,
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Complimentary White-Glove Courier on orders \$1,000+  •  Code: TEST50',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: LuxuryTheme.obsidian,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // LV-style Editorial Hero Campaign
        SliverToBoxAdapter(
          child: Container(
            height: 250,
            margin: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [LuxuryTheme.obsidian, LuxuryTheme.espresso],
              ),
              border: Border.all(
                color: LuxuryTheme.champagneGold.withValues(alpha: 0.45),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (featured.isNotEmpty)
                  Opacity(
                    opacity: 0.34,
                    child: LuxuryNetworkImage(url: featured.first.imageUrl),
                  ),
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: LuxuryTheme.champagneGold,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'AUTUMN / WINTER ATELIER',
                          style: TextStyle(
                            color: LuxuryTheme.obsidian,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.4,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'The Heritage Trunk & Couture Edit',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: LuxuryTheme.ivory,
                              fontSize: 24,
                              height: 1.15,
                            ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Curated leathercraft, Parisian tailoring, and Swiss horology.',
                        style: TextStyle(
                          color: LuxuryTheme.warmCream,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 14),
                      ElevatedButton(
                        onPressed: onBrowseCollections,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: LuxuryTheme.ivory,
                          foregroundColor: LuxuryTheme.obsidian,
                          minimumSize: const Size(160, 40),
                        ),
                        child: const Text('DISCOVER COLLECTION'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // Myntra-style Category Quick Pills
        SliverToBoxAdapter(
          child: SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: CatalogSeedData.categories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = CatalogSeedData.categories[index];
                return ActionChip(
                  label: Text(cat),
                  onPressed: () {
                    catalog.setCategory(cat);
                    onBrowseCollections();
                  },
                );
              },
            ),
          ),
        ),
        // Flipkart-style Flash Atelier Deals
        if (flashDeals.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.bolt_rounded,
                        color: LuxuryTheme.crimson,
                        size: 20,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Private Flash Deals',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {
                      catalog.toggleFlashDealsOnly(true);
                      onBrowseCollections();
                    },
                    child: const Text('View All'),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 265,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: flashDeals.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return SizedBox(
                    width: 175,
                    child: LuxuryProductCard(product: flashDeals[index]),
                  );
                },
              ),
            ),
          ),
        ],
        // Featured Maison Grid
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Curated Maison Pieces',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton(
                  onPressed: onBrowseCollections,
                  child: const Text('See Catalog'),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          sliver: SliverGrid.builder(
            itemCount: catalog.allProducts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.66,
            ),
            itemBuilder: (context, index) {
              final product = catalog.allProducts[index];
              return GestureDetector(
                onLongPress: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ProductDetailScreen(product: product),
                    ),
                  );
                },
                child: LuxuryProductCard(product: product),
              );
            },
          ),
        ),
      ],
    );
  }
}
