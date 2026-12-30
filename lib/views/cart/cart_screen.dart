import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/models/promo_code.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../widgets/luxury_product_card.dart';
import 'checkout_screen.dart';

/// Dark luxury Cart screen modeled directly after the right screen in the reference:
/// - Minimal header (menu/back, brand, bag badge)
/// - Giant thin champagne-gold "Cart" headline + item count subtitle
/// - Oval dark thumbnails with name, NPR price, (− qty +) stepper, and × remove
/// - Summary row ("Free shipping + return" & large champagne-gold total with muted .00)
/// - Pill-shaped "Order" CTA with champagne-gold circular checkmark & >>> chevrons
class CartScreen extends StatefulWidget {
  const CartScreen({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _promoController = TextEditingController();
  bool _showPromo = false;

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartViewModel>();
    final split = CurrencyFormatter.splitNpr(cart.grandTotal);

    return Container(
      color: LuxuryTheme.obsidian,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AtelierHeader(
              cartCount: cart.totalCount,
              brandName: 'Himalaya',
              leadingIcon: widget.onBack != null
                  ? Icons.notes_rounded
                  : Icons.arrow_back_ios_new_rounded,
              onLeadingTap: widget.onBack,
            ),
            // Cart headline
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cart',
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge
                              ?.copyWith(
                                fontSize: 48,
                                fontWeight: FontWeight.w200,
                                color: LuxuryTheme.champagneGold,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          cart.totalCount == 1
                              ? '1 item awaiting checkout'
                              : '${cart.totalCount} items awaiting checkout',
                          style: const TextStyle(
                            color: LuxuryTheme.taupe,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (cart.items.isNotEmpty)
                    TextButton(
                      onPressed: cart.clear,
                      child: const Text(
                        'Clear',
                        style: TextStyle(color: LuxuryTheme.taupe),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: cart.items.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.shopping_bag_outlined,
                            size: 52,
                            color: LuxuryTheme.taupe,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Your Cart is empty',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: LuxuryTheme.ivory,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Explore Nepali crafts to add pieces.',
                            style: TextStyle(
                              color: LuxuryTheme.taupe,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                      children: [
                        ...cart.items.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 18),
                            child: Row(
                              children: [
                                // Tall oval dark product thumbnail
                                Container(
                                  width: 82,
                                  height: 112,
                                  decoration: BoxDecoration(
                                    color: LuxuryTheme.cardDark,
                                    borderRadius: BorderRadius.circular(42),
                                    border: Border.all(
                                      color: LuxuryTheme.border,
                                    ),
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  child: LuxuryNetworkImage(url: item.imageUrl),
                                ),
                                const SizedBox(width: 18),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              item.title,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: LuxuryTheme.warmCream,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            constraints: const BoxConstraints(),
                                            padding: EdgeInsets.zero,
                                            tooltip: 'Remove item',
                                            onPressed: () =>
                                                cart.removeItem(item.id),
                                            icon: const Icon(
                                              Icons.close_rounded,
                                              size: 18,
                                              color: LuxuryTheme.taupe,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${item.selectedSize} • ${item.selectedColor}',
                                        style: const TextStyle(
                                          color: LuxuryTheme.taupe,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        CurrencyFormatter.formatNpr(
                                          item.lineTotal,
                                        ),
                                        style: const TextStyle(
                                          color: LuxuryTheme.ivory,
                                          fontSize: 20,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        children: [
                                          _qtyCircle(
                                            Icons.remove,
                                            () => cart.updateQuantity(
                                              item.id,
                                              item.quantity - 1,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                            ),
                                            child: Text(
                                              '${item.quantity}',
                                              style: const TextStyle(
                                                color: LuxuryTheme.ivory,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                          _qtyCircle(
                                            Icons.add,
                                            () => cart.updateQuantity(
                                              item.id,
                                              item.quantity + 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Collapsible promo code card
                        InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () => setState(() => _showPromo = !_showPromo),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.local_offer_outlined,
                                  size: 16,
                                  color: LuxuryTheme.champagneGold,
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  'Have a Nepali promo code?',
                                  style: TextStyle(
                                    color: LuxuryTheme.warmCream,
                                    fontSize: 13,
                                  ),
                                ),
                                const Spacer(),
                                Icon(
                                  _showPromo
                                      ? Icons.expand_less
                                      : Icons.expand_more,
                                  color: LuxuryTheme.taupe,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (_showPromo) ...[
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: LuxuryTheme.cardDark,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: LuxuryTheme.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller: _promoController,
                                        textCapitalization:
                                            TextCapitalization.characters,
                                        decoration: const InputDecoration(
                                          hintText: 'NEPAL50 or HIMALAYA20',
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    ElevatedButton(
                                      onPressed: () => cart.applyPromoCode(
                                        _promoController.text,
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        minimumSize: const Size(84, 48),
                                      ),
                                      child: const Text('APPLY'),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 6,
                                  children: PromoCode.sandboxPromos.map((p) {
                                    return ActionChip(
                                      label: Text(p.code),
                                      onPressed: () {
                                        _promoController.text = p.code;
                                        cart.applyPromoCode(p.code);
                                      },
                                    );
                                  }).toList(),
                                ),
                                if (cart.promoError != null)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Text(
                                      cart.promoError!,
                                      style: const TextStyle(
                                        color: LuxuryTheme.crimson,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                if (cart.appliedPromo != null)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Row(
                                      children: [
                                        Text(
                                          'Applied: ${cart.appliedPromo!.code} (-${CurrencyFormatter.formatNpr(cart.promoDiscount)})',
                                          style: const TextStyle(
                                            color: LuxuryTheme.emerald,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const Spacer(),
                                        TextButton(
                                          onPressed: cart.removePromo,
                                          child: const Text('Remove'),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
            ),
            // Bottom summary & pill "Order" button
            if (cart.items.isNotEmpty)
              Container(
                padding: const EdgeInsets.fromLTRB(24, 14, 24, 20),
                decoration: const BoxDecoration(
                  color: LuxuryTheme.obsidian,
                  border: Border(
                    top: BorderSide(color: LuxuryTheme.borderSoft),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              cart.shippingFee == 0
                                  ? 'Free shipping'
                                  : 'Shipping ${CurrencyFormatter.formatNpr(cart.shippingFee)}',
                              style: const TextStyle(
                                color: LuxuryTheme.warmCream,
                                fontSize: 13,
                              ),
                            ),
                            const Text(
                              '+ easy return',
                              style: TextStyle(
                                color: LuxuryTheme.taupe,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: split.whole,
                                style: const TextStyle(
                                  color: LuxuryTheme.champagneGold,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                              TextSpan(
                                text: split.fraction,
                                style: const TextStyle(
                                  color: LuxuryTheme.taupe,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    _OrderPillButton(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const CheckoutScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _qtyCircle(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: LuxuryTheme.border),
          color: LuxuryTheme.cardDark,
        ),
        child: Icon(icon, size: 15, color: LuxuryTheme.warmCream),
      ),
    );
  }
}

class _OrderPillButton extends StatelessWidget {
  const _OrderPillButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: LuxuryTheme.cardDark,
          borderRadius: BorderRadius.circular(36),
          border: Border.all(color: LuxuryTheme.border),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: LuxuryTheme.champagneGold,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_rounded,
                color: LuxuryTheme.obsidian,
                size: 22,
              ),
            ),
            const Expanded(
              child: Text(
                'Order',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: LuxuryTheme.ivory,
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.6,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 16),
              child: Text(
                '>>>',
                style: TextStyle(
                  color: LuxuryTheme.taupe,
                  fontSize: 13,
                  letterSpacing: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
