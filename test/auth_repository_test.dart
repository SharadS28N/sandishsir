import 'package:classwork/data/models/user_profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppUserProfile model mapping', () {
    test('maps signed-in user correctly', () {
      const mapped = AppUserProfile(
        uid: 'user-123',
        email: 'aarav@himalaya.np',
        displayName: 'Aarav Sharma',
        isAnonymous: false,
        photoUrl: 'https://example.com/photo.jpg',
      );

      expect(mapped.uid, 'user-123');
      expect(mapped.email, 'aarav@himalaya.np');
      expect(mapped.displayName, 'Aarav Sharma');
      expect(mapped.isAnonymous, false);
      expect(mapped.photoUrl, 'https://example.com/photo.jpg');
    });

    test('maps anonymous guest user correctly', () {
      const mapped = AppUserProfile(
        uid: 'anon-456',
        email: '',
        displayName: 'Guest',
        isAnonymous: true,
        photoUrl: null,
      );

      expect(mapped.uid, 'anon-456');
      expect(mapped.email, '');
      expect(mapped.displayName, 'Guest');
      expect(mapped.isAnonymous, true);
      expect(mapped.photoUrl, isNull);
    });
  });
}
