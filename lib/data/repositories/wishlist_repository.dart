import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/firebase_bootstrap_service.dart';

abstract class WishlistRepository {
  Stream<Set<String>> watchWishlistIds(String uid);
  Future<void> toggleWishlist(String uid, String productId);
}

class FirestoreWishlistRepository implements WishlistRepository {
  FirebaseFirestore? get _db => FirebaseBootstrapService.isInitialized
      ? FirebaseBootstrapService.firestore
      : null;

  final Map<String, Set<String>> _memoryFallback = {};
  final StreamController<Set<String>> _memoryController =
      StreamController<Set<String>>.broadcast();

  bool _isLocalUid(String uid) => uid.startsWith('local-') || _db == null;

  CollectionReference<Map<String, dynamic>> _col(String uid) =>
      _db!.collection('users').doc(uid).collection('wishlist');

  @override
  Stream<Set<String>> watchWishlistIds(String uid) {
    if (_isLocalUid(uid)) {
      return Stream.multi((emitter) {
        emitter.add(Set.unmodifiable(_memoryFallback[uid] ?? const <String>{}));
        final sub = _memoryController.stream.listen((_) {
          emitter.add(
            Set.unmodifiable(_memoryFallback[uid] ?? const <String>{}),
          );
        });
        emitter.onCancel = sub.cancel;
      });
    }

    return _col(uid)
        .snapshots()
        .map((snap) => snap.docs.map((d) => d.id).toSet());
  }

  @override
  Future<void> toggleWishlist(String uid, String productId) async {
    if (_isLocalUid(uid)) {
      final set = Set<String>.from(_memoryFallback[uid] ?? const <String>{});
      if (!set.add(productId)) set.remove(productId);
      _memoryFallback[uid] = set;
      _memoryController.add(set);
      return;
    }

    final ref = _col(uid).doc(productId);
    final snap = await ref.get();
    if (snap.exists) {
      await ref.delete();
    } else {
      await ref.set({'addedAt': FieldValue.serverTimestamp()});
    }
  }
}
