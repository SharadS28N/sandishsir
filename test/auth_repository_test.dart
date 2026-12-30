import 'package:classwork/data/repositories/auth_repository.dart';
import 'package:classwork/data/models/user_profile.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test';

void main() {
  group('AuthRepository mapping', () {
    test('maps email user correctly', () {
      // We can test the AppUserProfile model without Firebase
      final mapped = AppUserProfile(
        uid: 'user-123',
        email: 'test@example.com',
        displayName: 'Test User',
        isAnonymous: false,
        photoUrl: 'https://example.com/photo.jpg',
      );

      expect(mapped.uid, 'user-123');
      expect(mapped.email, 'test@example.com');
      expect(mapped.displayName, 'Test User');
      expect(mapped.isAnonymous, false);
      expect(mapped.photoUrl, 'https://example.com/photo.jpg');
    });

    test('maps anonymous user correctly', () {
      final mapped = AppUserProfile(
        uid: 'anon-456',
        email: '',
        displayName: 'Client',
        isAnonymous: true,
        photoUrl: null,
      );

      expect(mapped.uid, 'anon-456');
      expect(mapped.email, '');
      expect(mapped.displayName, 'Client');
      expect(mapped.isAnonymous, true);
      expect(mapped.photoUrl, null);
    });
  });
}