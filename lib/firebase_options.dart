import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Firebase configuration for the Maison Aurèle Android app.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return android;
    }
    throw UnsupportedError(
      'Firebase has only been configured for Android. '
      'Run flutterfire configure to add another platform.',
    );
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDqisNh10VJ4mYhgJo50qmXKXvM9UFZz44',
    appId: '1:957313664987:android:0867b3c46d9aa08f6bc9fe',
    messagingSenderId: '957313664987',
    projectId: 'e-commerce-8f6f9',
    storageBucket: 'e-commerce-8f6f9.firebasestorage.app',
  );
}
