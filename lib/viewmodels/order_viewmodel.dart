import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/models/address.dart';
import '../data/models/cart_item.dart';
import '../data/models/order_model.dart';
import '../data/repositories/address_repository.dart';
import '../data/repositories/order_repository.dart';

class OrderViewModel extends ChangeNotifier {
  OrderViewModel(this._orderRepo, this._addressRepo);

  final OrderRepository _orderRepo;
  final AddressRepository _addressRepo;

  StreamSubscription<List<OrderModel>>? _ordersSub;
  StreamSubscription<List<ShippingAddress>>? _addrSub;
  String? _uid;

  List<OrderModel> _orders = [];
  List<ShippingAddress> _addresses = [FirestoreAddressRepository.defaultTestAddress];
  bool _placingOrder = false;

  List<OrderModel> get orders => _orders;
  List<ShippingAddress> get addresses => _addresses;
  bool get isPlacingOrder => _placingOrder;

  void bindUser(String? uid) {
    if (_uid == uid) return;
    _uid = uid;
    _ordersSub?.cancel();
    _addrSub?.cancel();
    if (uid == null) {
      _orders = [];
      _addresses = [FirestoreAddressRepository.defaultTestAddress];
      notifyListeners();
      return;
    }
    _ordersSub = _orderRepo.watchOrders(uid).listen((data) {
      _orders = data;
      notifyListeners();
    });
    _addrSub = _addressRepo.watchAddresses(uid).listen((data) {
      _addresses = data;
      notifyListeners();
    });
  }

  Future<void> saveAddress(ShippingAddress address) async {
    final uid = _uid;
    if (uid == null) return;
    await _addressRepo.saveAddress(uid, address);
  }

  Future<OrderModel?> placeTestOrder({
    required List<CartItem> items,
    required ShippingAddress address,
    required double subtotal,
    required double discount,
    required double shippingFee,
    required double total,
    required String paymentMethod,
    String? promoCode,
  }) async {
    final uid = _uid;
    if (uid == null || items.isEmpty) return null;

    _placingOrder = true;
    notifyListeners();
    try {
      final id = 'TEST-${DateTime.now().millisecondsSinceEpoch.toString().substring(6)}';
      final order = OrderModel(
        id: id,
        items: List.of(items),
        address: address,
        subtotal: subtotal,
        discount: discount,
        shippingFee: shippingFee,
        total: total,
        paymentMethod: paymentMethod,
        status: OrderStatus.confirmed,
        createdAt: DateTime.now(),
        promoCode: promoCode,
        isTestOrder: true,
      );
      await _orderRepo.placeOrder(uid, order);
      return order;
    } finally {
      _placingOrder = false;
      notifyListeners();
    }
  }

  Future<void> advanceTestOrderStatus(OrderModel order) async {
    final uid = _uid;
    final next = order.status.next;
    if (uid == null || next == null) return;
    await _orderRepo.updateOrderStatus(uid, order.id, next);
  }

  @override
  void dispose() {
    _ordersSub?.cancel();
    _addrSub?.cancel();
    super.dispose();
  }
}
