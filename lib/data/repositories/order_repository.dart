import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/order_model.dart';
import '../services/firebase_bootstrap_service.dart';

abstract class OrderRepository {
  Stream<List<OrderModel>> watchOrders(String uid);
  Future<void> placeOrder(String uid, OrderModel order);
  Future<void> updateOrderStatus(
    String uid,
    String orderId,
    OrderStatus status,
  );
}

class FirestoreOrderRepository implements OrderRepository {
  FirebaseFirestore? get _db => FirebaseBootstrapService.isInitialized
      ? FirebaseBootstrapService.firestore
      : null;

  final Map<String, List<OrderModel>> _memoryFallback = {};
  final StreamController<List<OrderModel>> _memoryController =
      StreamController<List<OrderModel>>.broadcast();

  bool _isLocalUid(String uid) => uid.startsWith('local-') || _db == null;

  CollectionReference<Map<String, dynamic>> _col(String uid) =>
      _db!.collection('users').doc(uid).collection('orders');

  @override
  Stream<List<OrderModel>> watchOrders(String uid) {
    if (_isLocalUid(uid)) {
      return Stream.multi((emitter) {
        emitter.add(List.unmodifiable(_memoryFallback[uid] ?? const []));
        final sub = _memoryController.stream.listen((_) {
          emitter.add(List.unmodifiable(_memoryFallback[uid] ?? const []));
        });
        emitter.onCancel = sub.cancel;
      });
    }

    return _col(uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((d) => OrderModel.fromMap(d.data(), docId: d.id))
              .toList(),
        );
  }

  @override
  Future<void> placeOrder(String uid, OrderModel order) async {
    if (_isLocalUid(uid)) {
      final list = List<OrderModel>.from(_memoryFallback[uid] ?? const [])
        ..insert(0, order);
      _memoryFallback[uid] = list;
      _memoryController.add(list);
      return;
    }

    await _col(uid).doc(order.id).set(order.toMap());
  }

  @override
  Future<void> updateOrderStatus(
    String uid,
    String orderId,
    OrderStatus status,
  ) async {
    if (_isLocalUid(uid)) {
      final list = List<OrderModel>.from(_memoryFallback[uid] ?? const []);
      final idx = list.indexWhere((o) => o.id == orderId);
      if (idx >= 0) {
        final o = list[idx];
        list[idx] = OrderModel(
          id: o.id,
          items: o.items,
          address: o.address,
          subtotal: o.subtotal,
          discount: o.discount,
          shippingFee: o.shippingFee,
          total: o.total,
          paymentMethod: o.paymentMethod,
          status: status,
          createdAt: o.createdAt,
          promoCode: o.promoCode,
          isTestOrder: o.isTestOrder,
        );
        _memoryFallback[uid] = list;
        _memoryController.add(list);
      }
      return;
    }

    await _col(uid).doc(orderId).update({'status': status.name});
  }
}
