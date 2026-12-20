import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/models/promo_code.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../widgets/luxury_product_card.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _promoController = TextEditingController();

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartViewModel>();

    return Column(
      children: [
        AppBar(
          title: Text('SHOPPING BAG (${cart.totalCount})'),
          actions: [
            if (cart.items.isNotEmpty)
              TextButton(
                onPressed: cart.clear,
                child: const Text(
                  'Clear',
                  style: TextStyle(color: LuxuryTheme.crimson),
                ),
              ),
          ],
        ),
        Expanded(
          child: cart.items.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.shopping_bag_outlined,
                        size: 54,
                        color: LuxuryTheme.taupe,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Your Atelier Bag is empty',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Explore our collections to add pieces for testing.',
                        style: TextStyle(color: LuxuryTheme.taupe, fontSize: 13),
                      ),
                    ],
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  children: [
                    ...cart.items.map(
                      (item) => Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: LuxuryTheme.border),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: SizedBox(
                                width: 76,
                                height: 90,
                                child: LuxuryNetworkImage(url: item.imageUrl),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.brand,
                                    style: const TextStyle(
                                      color: LuxuryTheme.deepGold,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.1,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13.5,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${item.selectedSize} • ${item.selectedColor}',
                                    style: const TextStyle(
                                      color: LuxuryTheme.taupe,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Text(
                                        CurrencyFormatter.format(item.lineTotal),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const Spacer(),
                                      _qtyButton(
                                        Icons.remove,
                                        () => cart.updateQuantity(
                                          item.id,
                                          item.quantity - 1,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                        ),
                                        child: Text(
                                          '${item.quantity}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      _qtyButton(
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
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: LuxuryTheme.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Test Promo Code',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _promoController,
                                  textCapitalization:
                                      TextCapitalization.characters,
                                  decoration: const InputDecoration(
                                    hintText: 'Try TEST50 or MAISON20',
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: () =>
                                    cart.applyPromoCode(_promoController.text),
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
                                    'Applied: ${cart.appliedPromo!.code}',
                                    style: const TextStyle(
                                      color: LuxuryTheme.emerald,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12.5,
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
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: LuxuryTheme.warmCream,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: LuxuryTheme.border),
                      ),
                      child: Column(
                        children: [
                          _summaryRow(
                            'Subtotal',
                            CurrencyFormatter.format(cart.subtotal),
                          ),
                          if (cart.promoDiscount > 0)
                            _summaryRow(
                              'Promo Savings',
                              '-${CurrencyFormatter.format(cart.promoDiscount)}',
                              valueColor: LuxuryTheme.emerald,
                            ),
                          _summaryRow(
                            'White-Glove Courier',
                            cart.shippingFee == 0
                                ? 'COMPLIMENTARY'
                                : CurrencyFormatter.format(cart.shippingFee),
                          ),
                          const Divider(height: 20),
                          _summaryRow(
                            'Total (Test Sandbox)',
                            CurrencyFormatter.format(cart.grandTotal),
                            bold: true,
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const CheckoutScreen(),
                                  ),
                                );
                              },
                              child: const Text('PROCEED TO TEST CHECKOUT'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(color: LuxuryTheme.border),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 16),
      ),
    );
  }

  Widget _summaryRow(
    String label,
    String value, {
    bool bold = false,
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              fontSize: bold ? 15 : 13.5,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
              fontSize: bold ? 17 : 13.5,
              color: valueColor ?? LuxuryTheme.obsidian,
            ),
          ),
        ],
      ),
    );
  }
}
