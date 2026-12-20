import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/theme/luxury_theme.dart';
import '../../data/services/cloudinary_image_upload_service.dart';

class CloudinaryTestPanel extends StatefulWidget {
  const CloudinaryTestPanel({super.key});

  @override
  State<CloudinaryTestPanel> createState() => _CloudinaryTestPanelState();
}

class _CloudinaryTestPanelState extends State<CloudinaryTestPanel> {
  final _picker = ImagePicker();
  final _uploader = CloudinaryImageUploadService();
  Uri? _uploadedImage;
  String? _error;
  bool _isUploading = false;

  Future<void> _uploadImage() async {
    setState(() {
      _isUploading = true;
      _error = null;
    });

    try {
      final image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 85,
      );
      if (image == null) return;

      final uploadedImage = await _uploader.uploadImage(image);
      if (!mounted) return;
      setState(() => _uploadedImage = uploadedImage);
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  @override
  void dispose() {
    _uploader.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CLOUDINARY IMAGE TEST',
              style: Theme.of(context).textTheme.labelLarge
                  ?.copyWith(color: LuxuryTheme.deepGold, letterSpacing: 1.2),
            ),
            const SizedBox(height: 8),
            const Text(
              'Upload a test image and use its secure URL for product imagery.',
              style: TextStyle(color: LuxuryTheme.taupe, height: 1.4),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _isUploading ? null : _uploadImage,
              icon: _isUploading
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.cloud_upload_outlined),
              label: Text(_isUploading ? 'UPLOADING…' : 'UPLOAD TEST IMAGE'),
            ),
            if (_error != null) ...[
              const SizedBox(height: 10),
              Text(_error!, style: const TextStyle(color: LuxuryTheme.crimson)),
            ],
            if (_uploadedImage != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  _uploadedImage.toString(),
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 8),
              SelectableText(
                _uploadedImage.toString(),
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
