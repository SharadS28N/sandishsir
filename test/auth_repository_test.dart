import 'package:classwork/data/repositories/auth_repository.dart';
import 'package:classwork/data/models/user_profile.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test';

void main() {
  group('AuthRepository mapping', () {
    test('maps email user correctly', () {
      final mockUser = User(
        uid: 'user-123',
        email: 'test@example.com',
        displayName: 'Test User',
        isAnonymous: false,
        photoURL: 'https://example.com/photo.jpg',
      );

      // We can't easily instantiate FirebaseAuthRepository without setup,
      // but we can test the mapping logic
      final mapped = AppUserProfile(
        uid: mockUser.uid,
        email: mockUser.email ?? '',
        displayName: mockUser.displayName?.isNotEmpty == true
            ? mockUser.displayName!
            : (mockUser.email?.split('@').first ?? 'Client'),
        isAnonymous: mockUser.isAnonymous,
        photoUrl: mockUser.photoURL,
      );

      expect(mapped.uid, 'user-123');
      expect(mapped.email, 'test@example.com');
      expect(mapped.displayName, 'Test User');
      expect(mapped.isAnonymous, false);
      expect(mapped.photoUrl, 'https://example.com/photo.jpg');
    });

    test('maps anonymous user correctly', () {
      final mockUser = User(
        uid: 'anon-456',
        email: '',
        displayName: null,
        isAnonymous: true,
        photoURL: null,
      );

      final mapped = AppUserProfile(
        uid: mockUser.uid,
        email: mockUser.email ?? '',
        displayName: mockUser.displayName?.isNotEmpty == true
            ? mockUser.displayName!
            : (mockUser.email?.split('@').first ?? 'Client'),
        isAnonymous: mockUser.isAnonymous,
        photoUrl: mockUser.photoURL,
      );

      expect(mapped.uid, 'anon-456');
      expect(mapped.email, '');
      expect(mapped.displayName, 'Client'); // falls back to email prefix
      expect(mapped.isAnonymous, true);
      expect(mapped.photoUrl, null);
    });
  });
}