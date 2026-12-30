import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/models/product.dart';
import '../../data/services/catalog_seed_data.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../../viewmodels/catalog_viewmodel.dart';
import '../catalog/product_detail_screen.dart';
import '../widgets/luxury_product_card.dart';

/// Dark luxury "Discover" screen modeled directly after the attached reference:
/// - Minimal header (menu, brand, bag badge)
/// - Giant thin champagne-gold "Discover" headline + "New Collection" subtitle
/// - Horizontal capsule/oval product showcase cards
/// - Feature highlight rows ("Warm Glow", "Handwoven Craft")
/// - Full Nepali artisan collection grid below
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onBrowseCollections,
    this.onOpenCart,
    this.onOpenProfile,
  });

  final VoidCallback onBrowseCollections;
  final VoidCallback? onOpenCart;
  final VoidCallback? onOpenProfile;

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogViewModel>();
    final cartCount = context.watch<CartViewModel>().totalCount;
    final showcase = catalog.featuredProducts.isNotEmpty
        ? catalog.featuredProducts
        : catalog.allProducts;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [LuxuryTheme.obsidian, Color(0xFF171614), LuxuryTheme.obsidian],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: AtelierHeader(
                cartCount: cartCount,
                brandName: 'Himalaya',
                onLeadingTap: onOpenProfile,
                onBagTap: onOpenCart,
              ),
            ),
            // Hero Discover Title
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Discover',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontSize: 52,
                        fontWeight: FontWeight.w200,
                        color: LuxuryTheme.champagneGold,
                        letterSpacing: -1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'New Collection  •  Crafted in Nepal',
                      style: TextStyle(
                        color: LuxuryTheme.taupe,
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Oval / Pill Showcase Cards (matches reference image)
            SliverToBoxAdapter(
              child: SizedBox(
                height: 292,
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
                  scrollDirection: Axis.horizontal,
                  itemCount: showcase.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    return _OvalShowcaseCard(product: showcase[index]);
                  },
                ),
              ),
            ),
            // Feature Highlights (Warm Glow / Handwoven Craft)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                child: Column(
                  children: const [
                    _FeatureRow(
                      icon: Icons.wb_twilight_rounded,
                      title: 'Warm Glow',
                      subtitle:
                          'Patan brass & tempered glass creating a diffused ambient glow.',
                    ),
                    SizedBox(height: 18),
                    _FeatureRow(
                      icon: Icons.auto_awesome_outlined,
                      title: 'Nepali Craft',
                      subtitle:
                          'Direct from Kathmandu, Patan & Bhaktapur artisans in NPR.',
                    ),
                    SizedBox(height: 18),
                    _FeatureRow(
                      icon: Icons.local_shipping_outlined,
                      title: 'Free Valley Delivery',
                      subtitle:
                          'Complimentary courier on orders Rs. 5,000+  •  Code: NEPAL50',
                    ),
                  ],
                ),
              ),
            ),
            // Category filter pills
            SliverToBoxAdapter(
              child: SizedBox(
                height: 48,
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(24, 10, 24, 0),
                  scrollDirection: Axis.horizontal,
                  itemCount: CatalogSeedData.categories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final cat = CatalogSeedData.categories[index];
                    final selected = catalog.selectedCategory == cat;
                    return ChoiceChip(
                      label: Text(cat),
                      selected: selected,
                      onSelected: (_) {
                        catalog.setCategory(cat);
                        onBrowseCollections();
                      },
                    );
                  },
                ),
              ),
            ),
            // All Nepali Goods Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 26, 24, 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'All Pieces',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: LuxuryTheme.champagneGold,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.4,
                      ),
                    ),
                    TextButton(
                      onPressed: onBrowseCollections,
                      child: const Text('Explore all'),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              sliver: SliverGrid.builder(
                itemCount: catalog.allProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.68,
                ),
                itemBuilder: (context, index) =>
                    LuxuryProductCard(product: catalog.allProducts[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OvalShowcaseCard extends StatelessWidget {
  const _OvalShowcaseCard({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Container(
        width: 172,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF23211E), Color(0xFF151412)],
          ),
          borderRadius: BorderRadius.circular(88),
          border: Border.all(color: LuxuryTheme.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.45),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            LuxuryNetworkImage(url: product.imageUrl),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.45, 1.0],
                  colors: [
                    Colors.black.withValues(alpha: 0.12),
                    Colors.black.withValues(alpha: 0.18),
                    Colors.black.withValues(alpha: 0.85),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 24,
              child: Column(
                children: [
                  Text(
                    product.title,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: LuxuryTheme.ivory,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w400,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    CurrencyFormatter.formatNpr(product.price),
                    style: const TextStyle(
                      color: LuxuryTheme.champagneGold,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const RadialGradient(
              colors: [Color(0xFF3A3025), LuxuryTheme.cardDark],
            ),
            border: Border.all(
              color: LuxuryTheme.champagneGold.withValues(alpha: 0.25),
            ),
          ),
          child: Icon(icon, color: LuxuryTheme.champagneGold, size: 22),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: LuxuryTheme.champagneGold,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  color: LuxuryTheme.taupe,
                  fontSize: 12.5,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
