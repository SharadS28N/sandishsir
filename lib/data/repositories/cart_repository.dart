import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/cart_item.dart';
import '../services/firebase_bootstrap_service.dart';

abstract class CartRepository {
  Stream<List<CartItem>> watchCart(String uid);
  Future<void> addOrIncrement(String uid, CartItem item);
  Future<void> updateQuantity(String uid, String itemId, int quantity);
  Future<void> removeItem(String uid, String itemId);
  Future<void> clearCart(String uid);
}

class FirestoreCartRepository implements CartRepository {
  FirebaseFirestore? get _db => FirebaseBootstrapService.isInitialized
      ? FirebaseBootstrapService.firestore
      : null;

  final Map<String, List<CartItem>> _memoryFallback = {};
  final StreamController<List<CartItem>> _memoryController =
      StreamController<List<CartItem>>.broadcast();

  bool _isLocalUid(String uid) => uid.startsWith('local-') || _db == null;

  CollectionReference<Map<String, dynamic>> _col(String uid) =>
      _db!.collection('users').doc(uid).collection('cart');

  @override
  Stream<List<CartItem>> watchCart(String uid) {
    if (_isLocalUid(uid)) {
      return Stream.multi((emitter) {
        emitter.add(List.unmodifiable(_memoryFallback[uid] ?? const []));
        final sub = _memoryController.stream.listen((_) {
          emitter.add(List.unmodifiable(_memoryFallback[uid] ?? const []));
        });
        emitter.onCancel = sub.cancel;
      });
    }

    return _col(uid).snapshots().map(
      (snap) => snap.docs
          .map((d) => CartItem.fromMap(d.data(), docId: d.id))
          .toList(),
    );
  }

  @override
  Future<void> addOrIncrement(String uid, CartItem item) async {
    if (_isLocalUid(uid)) {
      final list = List<CartItem>.from(_memoryFallback[uid] ?? const []);
      final idx = list.indexWhere((e) => e.id == item.id);
      if (idx >= 0) {
        list[idx] = list[idx].copyWith(
          quantity: list[idx].quantity + item.quantity,
        );
      } else {
        list.add(item);
      }
      _memoryFallback[uid] = list;
      _memoryController.add(list);
      return;
    }

    try {
      final ref = _col(uid).doc(item.id);
      final snap = await ref.get();
      if (snap.exists) {
        final current = (snap.data()?['quantity'] as num?)?.toInt() ?? 1;
        await ref.update({'quantity': current + item.quantity});
      } else {
        await ref.set(item.toMap());
      }
    } catch (_) {
      final list = List<CartItem>.from(_memoryFallback[uid] ?? const []);
      list.add(item);
      _memoryFallback[uid] = list;
      _memoryController.add(list);
    }
  }

  @override
  Future<void> updateQuantity(String uid, String itemId, int quantity) async {
    if (quantity <= 0) {
      await removeItem(uid, itemId);
      return;
    }

    if (_isLocalUid(uid)) {
      final list = List<CartItem>.from(_memoryFallback[uid] ?? const []);
      final idx = list.indexWhere((e) => e.id == itemId);
      if (idx >= 0) {
        list[idx] = list[idx].copyWith(quantity: quantity);
        _memoryFallback[uid] = list;
        _memoryController.add(list);
      }
      return;
    }

    await _col(uid).doc(itemId).update({'quantity': quantity});
  }

  @override
  Future<void> removeItem(String uid, String itemId) async {
    if (_isLocalUid(uid)) {
      final list = List<CartItem>.from(_memoryFallback[uid] ?? const [])
        ..removeWhere((e) => e.id == itemId);
      _memoryFallback[uid] = list;
      _memoryController.add(list);
      return;
    }

    await _col(uid).doc(itemId).delete();
  }

  @override
  Future<void> clearCart(String uid) async {
    if (_isLocalUid(uid)) {
      _memoryFallback[uid] = [];
      _memoryController.add(const []);
      return;
    }

    final snap = await _col(uid).get();
    final batch = _db!.batch();
    for (final doc in snap.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }
}
