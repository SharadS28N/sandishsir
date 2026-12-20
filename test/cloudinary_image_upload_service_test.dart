import 'dart:convert';
import 'dart:typed_data';

import 'package:classwork/data/services/cloudinary_image_upload_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  test(
    'uploads with the unsigned preset and returns a secure Cloudinary URL',
    () async {
      final service = CloudinaryImageUploadService(
        cloudName: 'test-cloud',
        uploadPreset: 'test-preset',
        client: MockClient((request) async {
          expect(request.method, 'POST');
          expect(
            request.url,
            Uri.https('api.cloudinary.com', '/v1_1/test-cloud/image/upload'),
          );
          expect(request.body, contains('test-preset'));
          return http.Response(
            jsonEncode({
              'secure_url':
                  'https://res.cloudinary.com/test-cloud/image/upload/test.jpg',
            }),
            200,
          );
        }),
      );
      addTearDown(service.dispose);

      final url = await service.uploadImage(
        XFile.fromData(Uint8List.fromList([1, 2, 3]), name: 'sample.jpg'),
      );

      expect(
        url.toString(),
        'https://res.cloudinary.com/test-cloud/image/upload/test.jpg',
      );
    },
  );

  test(
    'rejects upload responses that are not secure Cloudinary URLs',
    () async {
      final service = CloudinaryImageUploadService(
        cloudName: 'test-cloud',
        uploadPreset: 'test-preset',
        client: MockClient(
          (_) async => http.Response(
            jsonEncode({'secure_url': 'http://example.com/image.jpg'}),
            200,
          ),
        ),
      );
      addTearDown(service.dispose);

      expect(
        () => service.uploadImage(
          XFile.fromData(Uint8List.fromList([1]), name: 'sample.jpg'),
        ),
        throwsFormatException,
      );
    },
  );

  test('rejects images larger than 10 MB before sending', () async {
    var sentRequest = false;
    final service = CloudinaryImageUploadService(
      cloudName: 'test-cloud',
      uploadPreset: 'test-preset',
      client: MockClient((_) async {
        sentRequest = true;
        return http.Response('', 500);
      }),
    );
    addTearDown(service.dispose);

    await expectLater(
      service.uploadImage(
        XFile.fromData(
          Uint8List(CloudinaryImageUploadService.maxImageBytes + 1),
          name: 'large.jpg',
        ),
      ),
      throwsStateError,
    );
    expect(sentRequest, isFalse);
  });
}
