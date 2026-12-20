import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/testing_banner.dart';
import '../../data/models/address.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../../viewmodels/order_viewmodel.dart';
import '../orders/orders_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _selectedPayment = 'Test Card •••• 4242 (Sandbox)';
  int _selectedAddressIndex = 0;

  static const _paymentMethods = [
    'Test Card •••• 4242 (Sandbox)',
    'UPI Test Sandbox (success@upi)',
    'Cash on Delivery (QA Simulation)',
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartViewModel>();
    final orderVm = context.watch<OrderViewModel>();
    final addresses = orderVm.addresses;
    final selectedAddress =
        addresses[_selectedAddressIndex.clamp(0, addresses.length - 1)];

    return Scaffold(
      appBar: AppBar(title: const Text('TEST CHECKOUT')),
      body: Column(
        children: [
          const TestingPhaseBanner(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Delivery Address',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    TextButton.icon(
                      onPressed: () => _addAddressDialog(context, orderVm),
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Add New'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...List.generate(addresses.length, (i) {
                  final addr = addresses[i];
                  final selected = _selectedAddressIndex == i;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      onTap: () => setState(() => _selectedAddressIndex = i),
                      leading: Icon(
                        selected
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: selected
                            ? LuxuryTheme.obsidian
                            : LuxuryTheme.taupe,
                      ),
                      title: Text(
                        '${addr.label} • ${addr.fullName}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text('${addr.formatted}\n${addr.phone}'),
                      tileColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: selected
                              ? LuxuryTheme.obsidian
                              : LuxuryTheme.border,
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 20),
                Text(
                  'Mock Payment Gateway',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                ..._paymentMethods.map(
                  (method) {
                    final selected = _selectedPayment == method;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        onTap: () => setState(() => _selectedPayment = method),
                        leading: Icon(
                          selected
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off,
                          color: selected
                              ? LuxuryTheme.obsidian
                              : LuxuryTheme.taupe,
                        ),
                        title: Text(method),
                        tileColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(
                            color: selected
                                ? LuxuryTheme.obsidian
                                : LuxuryTheme.border,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: LuxuryTheme.warmCream,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: LuxuryTheme.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Order Summary',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 8),
                      Text('${cart.totalCount} luxury piece(s)'),
                      const SizedBox(height: 4),
                      Text(
                        'Grand Total: ${CurrencyFormatter.format(cart.grandTotal)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'No real payment will be processed.',
                        style: TextStyle(
                          fontSize: 12,
                          color: LuxuryTheme.taupe,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: orderVm.isPlacingOrder || cart.items.isEmpty
                ? null
                : () async {
                    final order = await orderVm.placeTestOrder(
                      items: cart.items,
                      address: selectedAddress,
                      subtotal: cart.subtotal,
                      discount: cart.promoDiscount,
                      shippingFee: cart.shippingFee,
                      total: cart.grandTotal,
                      paymentMethod: _selectedPayment,
                      promoCode: cart.appliedPromo?.code,
                    );
                    if (order != null) {
                      await cart.clear();
                      if (!context.mounted) return;
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => const OrdersScreen(),
                        ),
                      );
                    }
                  },
            child: orderVm.isPlacingOrder
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: LuxuryTheme.ivory,
                    ),
                  )
                : const Text('PLACE TEST ORDER IN FIREBASE'),
          ),
        ),
      ),
    );
  }

  Future<void> _addAddressDialog(
    BuildContext context,
    OrderViewModel orderVm,
  ) async {
    final name = TextEditingController();
    final street = TextEditingController();
    final city = TextEditingController();
    final phone = TextEditingController(text: '+1 555-0100');

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Test Address'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Recipient Name'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: street,
                decoration: const InputDecoration(labelText: 'Street Address'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: city,
                decoration: const InputDecoration(labelText: 'City'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: phone,
                decoration: const InputDecoration(labelText: 'Phone'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (name.text.trim().isEmpty || street.text.trim().isEmpty) {
                return;
              }
              await orderVm.saveAddress(
                ShippingAddress(
                  id: 'addr_${DateTime.now().millisecondsSinceEpoch}',
                  label: 'Test',
                  fullName: name.text.trim(),
                  phone: phone.text.trim(),
                  street: street.text.trim(),
                  city: city.text.trim().isEmpty ? 'Paris' : city.text.trim(),
                  state: 'IDF',
                  postalCode: '75008',
                ),
              );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
