import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/product.dart';
import '../services/catalog_seed_data.dart';
import '../services/firebase_bootstrap_service.dart';

abstract class CatalogRepository {
  Stream<List<Product>> watchProducts();
  Future<void> seedCatalog({bool forceReset = false});
  Future<bool> checkFirestoreReachable();
}

class FirestoreCatalogRepository implements CatalogRepository {
  FirebaseFirestore? get _db => FirebaseBootstrapService.isInitialized
      ? FirebaseBootstrapService.firestore
      : null;

  @override
  Stream<List<Product>> watchProducts() {
    final db = _db;
    if (db == null) {
      return Stream.value(CatalogSeedData.products);
    }

    return db
        .collection('products')
        .snapshots()
        .map((snap) {
          if (snap.docs.isEmpty) {
            return CatalogSeedData.products;
          }
          return snap.docs
              .map((doc) => Product.fromMap(doc.data(), docId: doc.id))
              .toList();
        })
        .handleError((_) => CatalogSeedData.products);
  }

  @override
  Future<void> seedCatalog({bool forceReset = false}) async {
    final db = _db;
    if (db == null) return;

    final col = db.collection('products');
    if (!forceReset) {
      final existing = await col.limit(1).get();
      if (existing.docs.isNotEmpty) return;
    }

    final batch = db.batch();
    for (final product in CatalogSeedData.products) {
      batch.set(col.doc(product.id), product.toMap());
    }
    await batch.commit();
  }

  @override
  Future<bool> checkFirestoreReachable() async {
    final db = _db;
    if (db == null) return false;
    try {
      await db.collection('products').limit(1).get();
      return true;
    } catch (_) {
      return false;
    }
  }
}
