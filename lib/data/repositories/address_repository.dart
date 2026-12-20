import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/address.dart';
import '../services/firebase_bootstrap_service.dart';

abstract class AddressRepository {
  Stream<List<ShippingAddress>> watchAddresses(String uid);
  Future<void> saveAddress(String uid, ShippingAddress address);
}

class FirestoreAddressRepository implements AddressRepository {
  FirebaseFirestore? get _db => FirebaseBootstrapService.isInitialized
      ? FirebaseBootstrapService.firestore
      : null;

  static const ShippingAddress defaultTestAddress = ShippingAddress(
    id: 'default_atelier_test',
    label: 'Atelier Test Suite',
    fullName: 'Aarav Sharma (QA)',
    phone: '+1 555-0192',
    street: '742 Avenue Montaigne, Suite 4B',
    city: 'New York',
    state: 'NY',
    postalCode: '10022',
    isDefault: true,
  );

  final Map<String, List<ShippingAddress>> _memoryFallback = {};
  final StreamController<List<ShippingAddress>> _memoryController =
      StreamController<List<ShippingAddress>>.broadcast();

  bool _isLocalUid(String uid) => uid.startsWith('local-') || _db == null;

  CollectionReference<Map<String, dynamic>> _col(String uid) =>
      _db!.collection('users').doc(uid).collection('addresses');

  @override
  Stream<List<ShippingAddress>> watchAddresses(String uid) {
    if (_isLocalUid(uid)) {
      final initial = _memoryFallback[uid] ?? [defaultTestAddress];
      return Stream.multi((emitter) {
        emitter.add(List.unmodifiable(initial));
        final sub = _memoryController.stream.listen((_) {
          emitter.add(
            List.unmodifiable(_memoryFallback[uid] ?? [defaultTestAddress]),
          );
        });
        emitter.onCancel = sub.cancel;
      });
    }

    return _col(uid).snapshots().map((snap) {
      if (snap.docs.isEmpty) return [defaultTestAddress];
      return snap.docs
          .map((d) => ShippingAddress.fromMap(d.data(), docId: d.id))
          .toList();
    });
  }

  @override
  Future<void> saveAddress(String uid, ShippingAddress address) async {
    if (_isLocalUid(uid)) {
      final list = List<ShippingAddress>.from(
        _memoryFallback[uid] ?? [defaultTestAddress],
      );
      list.removeWhere((a) => a.id == address.id);
      list.insert(0, address);
      _memoryFallback[uid] = list;
      _memoryController.add(list);
      return;
    }

    await _col(uid).doc(address.id).set(address.toMap());
  }
}
