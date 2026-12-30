import 'package:classwork/data/models/address.dart';
import 'package:classwork/data/models/cart_item.dart';
import 'package:classwork/data/models/order_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CartItem model tests', () {
    const item = CartItem(
      id: 'item_1',
      productId: 'lumie_brass_lamp',
      title: 'Patan Brass Lantern',
      brand: 'HIMALAYA ATELIER',
      imageUrl: 'https://example.com/lamp.jpg',
      unitPrice: 4850,
      mrp: 6200,
      selectedSize: 'Medium',
      selectedColor: 'Obsidian Brass',
      quantity: 2,
    );

    test('calculates lineTotal as unitPrice * quantity', () {
      expect(item.lineTotal, 9700);
    });

    test('copyWith updates quantity without mutating original', () {
      final updated = item.copyWith(quantity: 3);
      expect(updated.quantity, 3);
      expect(updated.lineTotal, 14550);
      expect(item.quantity, 2);
    });

    test('fromMap and toMap round-trip accurately', () {
      final copy = CartItem.fromMap(item.toMap(), docId: item.id);
      expect(copy.id, item.id);
      expect(copy.title, item.title);
      expect(copy.unitPrice, item.unitPrice);
      expect(copy.quantity, item.quantity);
    });
  });

  group('ShippingAddress model tests', () {
    const address = ShippingAddress(
      id: 'addr_ktm',
      label: 'Home',
      fullName: 'Sita Gurung',
      phone: '+977 9841000000',
      street: 'Jhamsikhel',
      city: 'Lalitpur',
      state: 'Bagmati',
      postalCode: '44700',
    );

    test('formatted returns complete Nepali address string', () {
      expect(address.formatted, 'Jhamsikhel, Lalitpur, Bagmati 44700');
    });

    test('fromMap and toMap round-trip accurately', () {
      final copy = ShippingAddress.fromMap(address.toMap(), docId: address.id);
      expect(copy.fullName, 'Sita Gurung');
      expect(copy.city, 'Lalitpur');
      expect(copy.phone, '+977 9841000000');
    });
  });

  group('OrderModel & OrderStatus tests', () {
    test('OrderStatus advances sequentially until delivered', () {
      expect(OrderStatus.confirmed.next, OrderStatus.packed);
      expect(OrderStatus.packed.next, OrderStatus.dispatched);
      expect(OrderStatus.dispatched.next, OrderStatus.delivered);
      expect(OrderStatus.delivered.next, isNull);
    });

    test('OrderStatus.fromString falls back to confirmed for unknown value', () {
      expect(OrderStatus.fromString('unknown_status'), OrderStatus.confirmed);
      expect(OrderStatus.fromString('dispatched'), OrderStatus.dispatched);
    });

    test('OrderModel serializes and deserializes cleanly', () {
      final now = DateTime(2026, 12, 30, 10, 0);
      final order = OrderModel(
        id: 'ORD-101',
        items: const [
          CartItem(
            id: 'i1',
            productId: 'p1',
            title: 'Patan Brass Lantern',
            brand: 'HIMALAYA ATELIER',
            imageUrl: '',
            unitPrice: 4850,
            mrp: 6200,
            selectedSize: 'Medium',
            selectedColor: 'Obsidian Brass',
            quantity: 1,
          ),
        ],
        address: const ShippingAddress(
          id: 'a1',
          label: 'Home',
          fullName: 'Aarav Sharma',
          phone: '+977 9841000000',
          street: 'Durbar Marg',
          city: 'Kathmandu',
          state: 'Bagmati',
          postalCode: '44600',
        ),
        subtotal: 4850,
        discount: 0,
        shippingFee: 150,
        total: 5000,
        paymentMethod: 'eSewa Digital Wallet (Test Sandbox)',
        status: OrderStatus.confirmed,
        createdAt: now,
      );

      final roundTrip = OrderModel.fromMap(order.toMap(), docId: order.id);
      expect(roundTrip.id, 'ORD-101');
      expect(roundTrip.items.length, 1);
      expect(roundTrip.total, 5000);
      expect(roundTrip.address.city, 'Kathmandu');
      expect(roundTrip.status, OrderStatus.confirmed);
    });
  });
}
