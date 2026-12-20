import 'address.dart';
import 'cart_item.dart';

enum OrderStatus {
  confirmed('Confirmed', 'Order received by Atelier'),
  packed('Atelier Packed', 'Quality-checked & ribbon wrapped'),
  dispatched('Dispatched', 'In transit via Priority Courier'),
  delivered('Delivered', 'Signed & delivered');

  const OrderStatus(this.label, this.subtitle);
  final String label;
  final String subtitle;

  static OrderStatus fromString(String value) {
    return OrderStatus.values.firstWhere(
      (s) => s.name == value,
      orElse: () => OrderStatus.confirmed,
    );
  }

  OrderStatus? get next {
    final idx = OrderStatus.values.indexOf(this);
    if (idx < OrderStatus.values.length - 1) {
      return OrderStatus.values[idx + 1];
    }
    return null;
  }
}

class OrderModel {
  const OrderModel({
    required this.id,
    required this.items,
    required this.address,
    required this.subtotal,
    required this.discount,
    required this.shippingFee,
    required this.total,
    required this.paymentMethod,
    required this.status,
    required this.createdAt,
    this.promoCode,
    this.isTestOrder = true,
  });

  final String id;
  final List<CartItem> items;
  final ShippingAddress address;
  final double subtotal;
  final double discount;
  final double shippingFee;
  final double total;
  final String paymentMethod;
  final OrderStatus status;
  final DateTime createdAt;
  final String? promoCode;
  final bool isTestOrder;

  factory OrderModel.fromMap(Map<String, dynamic> map, {String? docId}) {
    final rawItems = map['items'] as List? ?? const [];
    final rawAddress = map['address'] as Map<String, dynamic>? ?? const {};
    return OrderModel(
      id: docId ?? (map['id'] as String? ?? ''),
      items: rawItems
          .map((e) => CartItem.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(),
      address: ShippingAddress.fromMap(rawAddress),
      subtotal: (map['subtotal'] as num?)?.toDouble() ?? 0,
      discount: (map['discount'] as num?)?.toDouble() ?? 0,
      shippingFee: (map['shippingFee'] as num?)?.toDouble() ?? 0,
      total: (map['total'] as num?)?.toDouble() ?? 0,
      paymentMethod: map['paymentMethod'] as String? ?? 'Test Card',
      status: OrderStatus.fromString(map['status'] as String? ?? 'confirmed'),
      createdAt: DateTime.tryParse(map['createdAt'] as String? ?? '') ??
          DateTime.now(),
      promoCode: map['promoCode'] as String?,
      isTestOrder: map['isTestOrder'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'items': items.map((e) => e.toMap()).toList(),
        'address': address.toMap(),
        'subtotal': subtotal,
        'discount': discount,
        'shippingFee': shippingFee,
        'total': total,
        'paymentMethod': paymentMethod,
        'status': status.name,
        'createdAt': createdAt.toIso8601String(),
        'promoCode': promoCode,
        'isTestOrder': isTestOrder,
      };
}
