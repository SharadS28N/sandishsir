import 'package:flutter/foundation.dart';

import '../data/repositories/catalog_repository.dart';
import '../data/services/firebase_bootstrap_service.dart';

/// ViewModel for the QA / Testing Phase Console.
class TestingConsoleViewModel extends ChangeNotifier {
  TestingConsoleViewModel(this._catalogRepo);

  final CatalogRepository _catalogRepo;

  bool _busy = false;
  bool? _firestoreReachable;
  String _statusMessage = 'Ready for testing';

  bool get isBusy => _busy;
  bool? get firestoreReachable => _firestoreReachable;
  String get statusMessage => _statusMessage;
  bool get firebaseInitialized => FirebaseBootstrapService.isInitialized;
  String? get firebaseError => FirebaseBootstrapService.initError;

  Future<void> runDiagnostics() async {
    _busy = true;
    _statusMessage = 'Checking Firestore connectivity...';
    notifyListeners();
    try {
      _firestoreReachable = await _catalogRepo.checkFirestoreReachable();
      _statusMessage = _firestoreReachable == true
          ? 'Firestore (${FirebaseBootstrapService.firestoreDatabaseId}) '
                'is live and reachable.'
          : 'Firestore not reachable yet — using local sandbox fallback.';
    } catch (e) {
      _firestoreReachable = false;
      _statusMessage = 'Diagnostics error: $e';
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> seedOrResetCatalog({bool forceReset = true}) async {
    _busy = true;
    _statusMessage = 'Seeding luxury catalog to Firestore...';
    notifyListeners();
    try {
      await _catalogRepo.seedCatalog(forceReset: forceReset);
      _firestoreReachable = true;
      _statusMessage = 'Seeded 10 luxury products into Firestore /products.';
    } catch (e) {
      _statusMessage =
          'Could not write to Firestore (check Firestore API/Rules): $e';
    } finally {
      _busy = false;
      notifyListeners();
    }
  }
}
