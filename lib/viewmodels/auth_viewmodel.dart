import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../data/models/user_profile.dart';
import '../data/repositories/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel(this._repo) {
    _sub = _repo.authStateChanges().listen(
      (profile) {
        _user = profile;
        _initializing = false;
        notifyListeners();
      },
      onError: (Object error) {
        _error = _friendlyError(error);
        _initializing = false;
        notifyListeners();
      },
    );
  }

  final AuthRepository _repo;
  StreamSubscription<AppUserProfile?>? _sub;

  AppUserProfile? _user;
  bool _initializing = true;
  bool _busy = false;
  String? _error;

  AppUserProfile? get user => _user;
  bool get isSignedIn => _user != null;
  bool get isInitializing => _initializing;
  bool get isBusy => _busy;
  String? get error => _error;

  void clearError() {
    if (_error != null) {
      _error = null;
      notifyListeners();
    }
  }

  Future<bool> signIn(String email, String password) async {
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      _user = await _repo.signInWithEmail(email, password);
      return true;
    } catch (e) {
      _error = _friendlyError(e);
      return false;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<bool> signUp(String email, String password, String name) async {
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      _user = await _repo.signUpWithEmail(email, password, name);
      return true;
    } catch (e) {
      _error = _friendlyError(e);
      return false;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<bool> signInWithGoogle() async {
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      _user = await _repo.signInWithGoogle();
      return true;
    } on GoogleSignInException catch (error) {
      if (error.code == GoogleSignInExceptionCode.canceled) {
        return false;
      }
      _error = _friendlyError(error);
      return false;
    } catch (e) {
      _error = _friendlyError(e);
      return false;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<bool> sendPasswordResetEmail(String email) async {
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      await _repo.sendPasswordResetEmail(email);
      return true;
    } catch (e) {
      _error = _friendlyError(e);
      return false;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _repo.signOut();
    _user = null;
    notifyListeners();
  }

  String _friendlyError(Object e) {
    if (e is FirebaseAuthException) {
      switch (e.code) {
        case 'user-not-found':
        case 'invalid-credential':
        case 'wrong-password':
          return 'Invalid email or password.';
        case 'email-already-in-use':
          return 'An account already exists for this email.';
        case 'weak-password':
          return 'Choose a stronger password with at least 6 characters.';
        case 'invalid-email':
          return 'Enter a valid email address.';
        case 'network-request-failed':
          return 'Could not connect. Check your internet connection and try again.';
        case 'operation-not-allowed':
          return 'This sign-in method is not enabled in Firebase Authentication.';
        case 'too-many-requests':
          return 'Too many attempts. Please wait a while and try again.';
        default:
          return 'Authentication failed (${e.code}). Please try again.';
      }
    }
    if (e is GoogleSignInException) {
      return e.description?.isNotEmpty == true
          ? 'Google sign-in failed: ${e.description}'
          : 'Google sign-in failed (${e.code}). Check the OAuth configuration.';
    }
    if (e is UnsupportedError) {
      return e.message?.toString() ?? 'This sign-in method is not supported.';
    }
    return 'Authentication failed: $e';
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
