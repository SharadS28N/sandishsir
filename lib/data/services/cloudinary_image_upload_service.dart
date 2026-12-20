import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class CloudinaryImageUploadService {
  CloudinaryImageUploadService({
    http.Client? client,
    String cloudName = defaultCloudName,
    String uploadPreset = defaultUploadPreset,
  }) : cloudName = cloudName.trim(),
       uploadPreset = uploadPreset.trim(),
       _client = client ?? http.Client(),
       _ownsClient = client == null;

  static const String defaultCloudName = String.fromEnvironment(
    'CLOUDINARY_CLOUD_NAME',
    defaultValue: 'e3ak64mw',
  );
  static const String defaultUploadPreset = String.fromEnvironment(
    'CLOUDINARY_UPLOAD_PRESET',
    defaultValue: 'ml_default',
  );
  static const int maxImageBytes = 10 * 1024 * 1024;

  final String cloudName;
  final String uploadPreset;
  final http.Client _client;
  final bool _ownsClient;

  Future<Uri> uploadImage(XFile image) async {
    if (cloudName.isEmpty || uploadPreset.isEmpty) {
      throw StateError(
        'Cloudinary is not configured. Set CLOUDINARY_CLOUD_NAME and '
        'CLOUDINARY_UPLOAD_PRESET at build time.',
      );
    }

    final imageBytes = await image.readAsBytes();
    if (imageBytes.isEmpty) {
      throw ArgumentError.value(image.name, 'image', 'Image file is empty.');
    }
    if (imageBytes.length > maxImageBytes) {
      throw StateError('Test image must be 10 MB or smaller.');
    }

    final request =
        http.MultipartRequest(
            'POST',
            Uri.https('api.cloudinary.com', '/v1_1/$cloudName/image/upload'),
          )
          ..fields['upload_preset'] = uploadPreset
          ..files.add(
            http.MultipartFile.fromBytes(
              'file',
              imageBytes,
              filename: image.name,
            ),
          );
    final response = await http.Response.fromStream(
      await _client.send(request),
    );
    final Object? decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Cloudinary returned an invalid response.');
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final error = decoded['error'];
      final message = error is Map<String, dynamic>
          ? error['message'] as String? ?? 'Unknown upload error.'
          : 'Unknown upload error.';
      throw CloudinaryUploadException(response.statusCode, message);
    }

    final secureUrl = decoded['secure_url'];
    final uri = secureUrl is String ? Uri.tryParse(secureUrl) : null;
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host != 'res.cloudinary.com') {
      throw const FormatException(
        'Cloudinary did not return a valid secure image URL.',
      );
    }
    return uri;
  }

  void dispose() {
    if (_ownsClient) _client.close();
  }
}

class CloudinaryUploadException implements Exception {
  const CloudinaryUploadException(this.statusCode, this.message);

  final int statusCode;
  final String message;

  @override
  String toString() => 'Cloudinary upload failed ($statusCode): $message';
}
