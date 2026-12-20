import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../models/user_profile.dart';
import '../services/firebase_bootstrap_service.dart';

abstract class AuthRepository {
  Stream<AppUserProfile?> authStateChanges();
  AppUserProfile? get currentUser;
  Future<AppUserProfile> signInWithEmail(String email, String password);
  Future<AppUserProfile> signUpWithEmail(
    String email,
    String password,
    String displayName,
  );
  Future<AppUserProfile> signInWithGoogle();
  Future<void> sendPasswordResetEmail(String email);
  Future<void> signOut();
}

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuth get _auth {
    if (!FirebaseBootstrapService.isInitialized) {
      throw StateError(
        'Firebase is not initialized. Check the Firebase app configuration.',
      );
    }
    return FirebaseAuth.instance;
  }

  AppUserProfile _mapUser(User user) {
    return AppUserProfile(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName?.isNotEmpty == true
          ? user.displayName!
          : (user.email?.split('@').first ?? 'Client'),
      isAnonymous: user.isAnonymous,
      photoUrl: user.photoURL,
    );
  }

  @override
  Stream<AppUserProfile?> authStateChanges() {
    if (!FirebaseBootstrapService.isInitialized) {
      return Stream<AppUserProfile?>.error(
        StateError('Firebase is not initialized.'),
      );
    }
    return _auth.authStateChanges().map((user) {
      return user == null ? null : _mapUser(user);
    });
  }

  @override
  AppUserProfile? get currentUser {
    final user = _auth.currentUser;
    return user == null ? null : _mapUser(user);
  }

  @override
  Future<AppUserProfile> signInWithEmail(String email, String password) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = credential.user;
    if (user == null) {
      throw StateError('Firebase did not return a user after signing in.');
    }
    return _mapUser(user);
  }

  @override
  Future<AppUserProfile> signUpWithEmail(
    String email,
    String password,
    String displayName,
  ) async {
    final auth = _auth;
    final credential = await auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = credential.user;
    if (user == null) {
      throw StateError('Firebase did not return a user after registration.');
    }
    await user.updateDisplayName(displayName.trim());
    await user.reload();
    return _mapUser(auth.currentUser ?? user);
  }

  @override
  Future<AppUserProfile> signInWithGoogle() async {
    if (kIsWeb) {
      final result = await _auth.signInWithPopup(GoogleAuthProvider());
      final user = result.user;
      if (user == null) {
        throw StateError(
          'Firebase did not return a user after Google sign-in.',
        );
      }
      return _mapUser(user);
    }

    if (defaultTargetPlatform != TargetPlatform.android) {
      throw UnsupportedError(
        'Google sign-in is currently configured for Android and web.',
      );
    }

    await FirebaseBootstrapService.ensureGoogleSignInInitialized();
    final googleUser = await GoogleSignIn.instance.authenticate();
    final googleAuth = googleUser.authentication;
    final idToken = googleAuth.idToken;
    if (idToken == null) {
      throw StateError(
        'Google did not return an ID token. Verify the Android OAuth client '
        'configuration in Firebase.',
      );
    }

    final credential = GoogleAuthProvider.credential(idToken: idToken);
    final result = await _auth.signInWithCredential(credential);
    final user = result.user;
    if (user == null) {
      throw StateError('Firebase did not return a user after Google sign-in.');
    }
    return _mapUser(user);
  }

  @override
  Future<void> sendPasswordResetEmail(String email) {
    return _auth.sendPasswordResetEmail(email: email.trim());
  }

  @override
  Future<void> signOut() async {
    if (FirebaseBootstrapService.isGoogleSignInInitialized) {
      await GoogleSignIn.instance.signOut();
    }
    await _auth.signOut();
  }
}
