import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/models/product.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../../viewmodels/wishlist_viewmodel.dart';
import '../cart/cart_screen.dart';
import '../widgets/luxury_product_card.dart';

/// Dark luxury product detail screen modeled after the center "Lumie Lamp" view:
/// - Giant thin champagne-gold title
/// - Large framed hero image with floating frosted feature callouts
/// - Glossy dark circular "Buy" button with shopping bag icon
class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late String _selectedSize;
  late String _selectedColor;

  @override
  void initState() {
    super.initState();
    _selectedSize = widget.product.sizes.first;
    _selectedColor = widget.product.colors.first;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final wishlist = context.watch<WishlistViewModel>();
    final cart = context.watch<CartViewModel>();
    final saved = wishlist.isSaved(p.id);
    final discount = p.discountPercent;

    return Scaffold(
      backgroundColor: LuxuryTheme.obsidian,
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.25),
            radius: 1.15,
            colors: [Color(0xFF28221B), LuxuryTheme.obsidian],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              AtelierHeader(
                cartCount: cart.totalCount,
                brandName: 'Himalaya',
                leadingIcon: Icons.arrow_back_ios_new_rounded,
                onLeadingTap: () => Navigator.of(context).pop(),
                onBagTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => Scaffold(
                        backgroundColor: LuxuryTheme.obsidian,
                        body: CartScreen(
                          onBack: () => Navigator.of(context).pop(),
                        ),
                      ),
                    ),
                  );
                },
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 6, 24, 32),
                  children: [
                    // Giant thin champagne-gold title
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            p.title,
                            style: Theme.of(context)
                                .textTheme
                                .displayMedium
                                ?.copyWith(
                                  fontSize: 38,
                                  fontWeight: FontWeight.w200,
                                  color: LuxuryTheme.champagneGold,
                                  height: 1.08,
                                ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => wishlist.toggle(p.id),
                          icon: Icon(
                            saved
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: saved
                                ? LuxuryTheme.champagneGold
                                : LuxuryTheme.warmCream,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Hero image with floating callout pills & circular Buy button
                    SizedBox(
                      height: 360,
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 260,
                            height: 330,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(130),
                              border: Border.all(
                                color: LuxuryTheme.champagneGold
                                    .withValues(alpha: 0.22),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: LuxuryTheme.champagneGold
                                      .withValues(alpha: 0.12),
                                  blurRadius: 48,
                                  spreadRadius: 4,
                                ),
                              ],
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: LuxuryNetworkImage(url: p.imageUrl),
                          ),
                          // Floating callout pill 1 (top-left)
                          Positioned(
                            top: 64,
                            left: 0,
                            child: _CalloutPill(
                              label: p.badge ?? 'Handcrafted',
                              pointRight: true,
                            ),
                          ),
                          // Floating callout pill 2 (bottom-right)
                          Positioned(
                            bottom: 112,
                            right: 0,
                            child: _CalloutPill(
                              label: p.category,
                              pointRight: false,
                            ),
                          ),
                          // Circular glossy dark Buy button
                          Positioned(
                            bottom: 8,
                            right: 8,
                            child: _CircularBuyButton(
                              onTap: () => _addToBag(context, cart, p),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Price row in NPR
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          CurrencyFormatter.formatNpr(p.price),
                          style: const TextStyle(
                            color: LuxuryTheme.champagneGold,
                            fontSize: 28,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        if (discount > 0) ...[
                          const SizedBox(width: 10),
                          Text(
                            CurrencyFormatter.formatNpr(p.mrp),
                            style: const TextStyle(
                              color: LuxuryTheme.taupe,
                              fontSize: 14,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '$discount% OFF',
                            style: const TextStyle(
                              color: LuxuryTheme.emerald,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                        const Spacer(),
                        const Icon(
                          Icons.star_rounded,
                          size: 16,
                          color: LuxuryTheme.champagneGold,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${p.rating} (${p.reviewCount})',
                          style: const TextStyle(
                            color: LuxuryTheme.warmCream,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Delivery & stock pill
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        color: LuxuryTheme.cardDark,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: LuxuryTheme.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.local_shipping_outlined,
                            size: 18,
                            color: LuxuryTheme.champagneGold,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '${p.deliveryEstimate}  •  ${p.stock} left in stock',
                              style: const TextStyle(
                                color: LuxuryTheme.warmCream,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Size',
                      style: TextStyle(
                        color: LuxuryTheme.taupe,
                        fontSize: 12,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: p.sizes
                          .map(
                            (size) => ChoiceChip(
                              label: Text(size),
                              selected: _selectedSize == size,
                              onSelected: (_) =>
                                  setState(() => _selectedSize = size),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Finish / Color',
                      style: TextStyle(
                        color: LuxuryTheme.taupe,
                        fontSize: 12,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: p.colors
                          .map(
                            (color) => ChoiceChip(
                              label: Text(color),
                              selected: _selectedColor == color,
                              onSelected: (_) =>
                                  setState(() => _selectedColor = color),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Craft Notes',
                      style: TextStyle(
                        color: LuxuryTheme.champagneGold,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      p.description,
                      style: const TextStyle(
                        color: LuxuryTheme.warmCream,
                        height: 1.55,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Materials: ${p.materials}',
                      style: const TextStyle(
                        color: LuxuryTheme.taupe,
                        fontSize: 12.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _addToBag(context, cart, p),
                        icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                        label: const Text('ADD TO CART'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _addToBag(
    BuildContext context,
    CartViewModel cart,
    Product p,
  ) async {
    await cart.addToBag(p, size: _selectedSize, color: _selectedColor);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${p.title} ($_selectedSize) to Cart'),
      ),
    );
  }
}

class _CalloutPill extends StatelessWidget {
  const _CalloutPill({required this.label, required this.pointRight});

  final String label;
  final bool pointRight;

  @override
  Widget build(BuildContext context) {
    final dot = Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(
        color: LuxuryTheme.champagneGold,
        shape: BoxShape.circle,
      ),
      child: Icon(
        pointRight ? Icons.north_east_rounded : Icons.north_west_rounded,
        size: 13,
        color: LuxuryTheme.obsidian,
      ),
    );

    final pill = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: LuxuryTheme.obsidian.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: LuxuryTheme.champagneGold.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: LuxuryTheme.ivory,
          fontSize: 11.5,
          fontWeight: FontWeight.w400,
        ),
      ),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: pointRight
          ? [pill, const SizedBox(width: 6), dot]
          : [dot, const SizedBox(width: 6), pill],
    );
  }
}

class _CircularBuyButton extends StatelessWidget {
  const _CircularBuyButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const RadialGradient(
            center: Alignment(-0.3, -0.3),
            radius: 0.9,
            colors: [Color(0xFF3E3830), Color(0xFF141312)],
          ),
          border: Border.all(
            color: LuxuryTheme.champagneGold.withValues(alpha: 0.4),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.65),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              color: LuxuryTheme.ivory,
              size: 20,
            ),
            SizedBox(height: 4),
            Text(
              'Buy',
              style: TextStyle(
                color: LuxuryTheme.ivory,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
