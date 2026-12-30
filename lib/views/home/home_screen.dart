import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/nepali_theme.dart';
import 'package:google_fonts/google_fonts.dart';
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
          title: const Text('HIMALAYA SHOP'),
          actions: [
            IconButton(
              tooltip: 'Search Collections',
              onPressed: onBrowseCollections,
              icon: const Icon(Icons.search_rounded),
            ),
          ],
        ),
        // Nepalese cultural quick delivery & promo strip
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: NepaliTheme.peaceWhite,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: NepaliTheme.border),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.local_shipping_outlined,
                  size: 18,
                  color: NepaliTheme.bhrikutiRed,
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Complimentary White-Glove Courier on orders Rs. 75,000+  •  Code: NEPAL50',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: NepaliTheme.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Nepalese Cultural Hero Campaign
        SliverToBoxAdapter(
          child: Container(
            height: 250,
            margin: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: NepaliTheme.deepSlate,
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (featured.isNotEmpty)
                  Opacity(
                    opacity: 0.3,
                    child: Image.network(
                      featured.first.imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: NepaliTheme.nepaliGold,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'HIMALAYAN COLLECTION',
                          style: TextStyle(
                            color: NepaliTheme.deepSlate,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Timeless Treasures from the Roof of the World',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: NepaliTheme.peaceWhite,
                          fontSize: 26,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Handcrafted by Nepalese artisans: prayer flags, pashmina, and thangka art.',
                        style: TextStyle(
                          color: NepaliTheme.peaceWhite,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: onBrowseCollections,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: NepaliTheme.nepaliGold,
                          foregroundColor: NepaliTheme.deepSlate,
                          minimumSize: const Size(160, 48),
                        ),
                        child: const Text('EXPLORE COLLECTION'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // Nepali Category Quick Pills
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
                return FilterChip(
                  label: Text(cat),
                  onSelected: (selected) {
                    catalog.setCategory(cat);
                    onBrowseCollections();
                  },
                  selected: catalog.selectedCategory == cat,
                  selectedColor: NepaliTheme.nepaliGold,
                  checkmarkColor: NepaliTheme.bhrikutiRed,
                  labelStyle: GoogleFonts.nunito(
                    fontSize: 12,
                    color: catalog.selectedCategory == cat
                        ? NepaliTheme.deepSlate
                        : NepaliTheme.monasteryGray,
                  ),
                );
              },
            ),
          ),
        ),
        // Flash Deals Section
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
                        color: NepaliTheme.bhrikutiRed,
                        size: 20,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Flash Deals',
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
        // Featured Products Section
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Featured Treasures',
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