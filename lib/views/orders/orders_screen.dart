import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/theme/luxury_theme.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/models/order_model.dart';
import '../../viewmodels/order_viewmodel.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderVm = context.watch<OrderViewModel>();
    final orders = orderVm.orders;

    return Scaffold(
      appBar: AppBar(title: const Text('ORDERS & TRACKING')),
      body: Column(
        children: [
          Expanded(
            child: orders.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.inventory_2_outlined,
                          size: 52,
                          color: LuxuryTheme.taupe,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'No orders yet',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Your orders and their delivery updates will appear here.',
                          style: TextStyle(color: LuxuryTheme.taupe),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: orders.length,
                    itemBuilder: (context, index) {
                      final order = orders[index];
                      return _OrderCard(order: order, orderVm: orderVm);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order, required this.orderVm});

  final OrderModel order;
  final OrderViewModel orderVm;

  @override
  Widget build(BuildContext context) {
    final currentStep = OrderStatus.values.indexOf(order.status);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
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
              Text(
                order.id,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: LuxuryTheme.cardElevated,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'SANDBOX',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: LuxuryTheme.champagneGold,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                CurrencyFormatter.format(order.total),
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${DateFormat.yMMMd().add_jm().format(order.createdAt)} • ${order.paymentMethod}',
            style: const TextStyle(color: LuxuryTheme.taupe, fontSize: 12),
          ),
          const Divider(height: 20),
          ...order.items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                '${item.quantity}x ${item.title} (${item.selectedSize})',
                style: const TextStyle(fontSize: 13),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(OrderStatus.values.length, (i) {
              final reached = i <= currentStep;
              return Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 3,
                            color: i == 0
                                ? Colors.transparent
                                : (reached
                                      ? LuxuryTheme.champagneGold
                                      : LuxuryTheme.border),
                          ),
                        ),
                        Icon(
                          reached
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked,
                          size: 18,
                          color: reached
                              ? LuxuryTheme.champagneGold
                              : LuxuryTheme.taupe,
                        ),
                        Expanded(
                          child: Container(
                            height: 3,
                            color: i == OrderStatus.values.length - 1
                                ? Colors.transparent
                                : (i < currentStep
                                      ? LuxuryTheme.champagneGold
                                      : LuxuryTheme.border),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      OrderStatus.values[i].label,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: reached
                            ? FontWeight.w700
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
          if (order.status.next != null) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => orderVm.advanceTestOrderStatus(order),
                icon: const Icon(Icons.fast_forward_rounded, size: 18),
                label: Text(
                  'QA: SIMULATE "${order.status.next!.label.toUpperCase()}"',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
