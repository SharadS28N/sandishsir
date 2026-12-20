import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../firebase_options.dart';

/// Initializes Firebase and the native Google identity provider.
class FirebaseBootstrapService {
  FirebaseBootstrapService._();

  static bool _initialized = false;
  static bool _googleSignInInitialized = false;
  static String? _initError;

  static bool get isInitialized => _initialized;
  static bool get isGoogleSignInInitialized => _googleSignInInitialized;
  static String? get initError => _initError;
  static const String firestoreDatabaseId = String.fromEnvironment(
    'FIRESTORE_DATABASE_ID',
    defaultValue: 'ecommerce-test',
  );

  static FirebaseFirestore get firestore {
    if (!_initialized) {
      throw StateError('Firebase must be initialized before using Firestore.');
    }
    return FirebaseFirestore.instanceFor(
      app: Firebase.app(),
      databaseId: firestoreDatabaseId,
    );
  }

  static Future<void> ensureInitialized() async {
    if (_initialized) return;
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      _initialized = true;
      _initError = null;
    } catch (e, st) {
      _initialized = false;
      _initError = e.toString();
      debugPrint('Firebase initialization failed: $e\n$st');
    }
  }

  static Future<void> ensureGoogleSignInInitialized() async {
    if (!_initialized) {
      throw StateError('Firebase must be initialized before Google sign-in.');
    }
    if (_googleSignInInitialized) return;

    await GoogleSignIn.instance.initialize();
    _googleSignInInitialized = true;
  }
}
