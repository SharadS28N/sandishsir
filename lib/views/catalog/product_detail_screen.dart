import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/models/product.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../../viewmodels/wishlist_viewmodel.dart';
import '../cart/cart_screen.dart';
import '../widgets/luxury_product_card.dart';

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
    final cart = context.read<CartViewModel>();
    final saved = wishlist.isSaved(p.id);
    final discount = p.discountPercent;

    return Scaffold(
      appBar: AppBar(
        title: Text(p.brand),
        actions: [
          IconButton(
            onPressed: () => wishlist.toggle(p.id),
            icon: Icon(
              saved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: saved ? LuxuryTheme.crimson : LuxuryTheme.obsidian,
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const Scaffold(body: CartScreen()),
                ),
              );
            },
            icon: const Icon(Icons.shopping_bag_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          SizedBox(height: 330, child: LuxuryNetworkImage(url: p.imageUrl)),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      p.brand,
                      style: const TextStyle(
                        color: LuxuryTheme.deepGold,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.4,
                        fontSize: 12,
                      ),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.star_rounded,
                      size: 17,
                      color: LuxuryTheme.champagneGold,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${p.rating} (${p.reviewCount} reviews)',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  p.title,
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontSize: 22),
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      CurrencyFormatter.format(p.price),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (discount > 0) ...[
                      const SizedBox(width: 10),
                      Text(
                        CurrencyFormatter.format(p.mrp),
                        style: const TextStyle(
                          fontSize: 15,
                          color: LuxuryTheme.taupe,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '$discount% OFF',
                        style: const TextStyle(
                          color: LuxuryTheme.emerald,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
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
                      Expanded(
                        child: Text(
                          '${p.deliveryEstimate}  •  ${p.stock} left in Atelier',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Select Size',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: p.sizes.map((size) {
                    return ChoiceChip(
                      label: Text(size),
                      selected: _selectedSize == size,
                      onSelected: (_) => setState(() => _selectedSize = size),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Select Finish / Color',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: p.colors.map((color) {
                    return ChoiceChip(
                      label: Text(color),
                      selected: _selectedColor == color,
                      onSelected: (_) => setState(() => _selectedColor = color),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Atelier Notes',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text(
                  p.description,
                  style: const TextStyle(
                    color: LuxuryTheme.espresso,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Craftsmanship: ${p.materials}',
                  style: const TextStyle(
                    color: LuxuryTheme.taupe,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: LuxuryTheme.border)),
          ),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await cart.addToBag(
                      p,
                      size: _selectedSize,
                      color: _selectedColor,
                    );
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Added ${p.title} ($_selectedSize) to Bag',
                        ),
                        backgroundColor: LuxuryTheme.obsidian,
                      ),
                    );
                  },
                  icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                  label: const Text('ADD TO BAG'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
