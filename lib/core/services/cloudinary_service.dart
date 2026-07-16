import 'dart:io';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;

class CloudinaryService {
  static const String cloudName = 'qbkdaxh4';
  static const String uploadPreset = 'elaw_images_presets';

  final CloudinaryPublic _cloudinary = CloudinaryPublic(
    cloudName,
    uploadPreset,
    cache: false,
  );

  // Upload single image
  Future<String> uploadImage(File imageFile) async {
    try {
      final CloudinaryResponse response = await _cloudinary.uploadFile(
        CloudinaryFile.fromFile(
          imageFile.path,
          resourceType:
              CloudinaryResourceType.Auto, // Use 'image' instead of 'auto'
        ),
      );
      return response.secureUrl;
    } catch (e) {
      throw Exception('Failed to upload image: $e');
    }
  }

  // Upload multiple images
  Future<List<String>> uploadMultipleImages(List<File> imageFiles) async {
    try {
      final List<String> urls = [];
      for (final file in imageFiles) {
        final url = await uploadImage(file);
        urls.add(url);
      }
      return urls;
    } catch (e) {
      throw Exception('Failed to upload images: $e');
    }
  }

  // Pick image from gallery
  Future<File?> pickImageFromGallery() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 80,
      );
      if (image != null) {
        return File(image.path);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to pick image: $e');
    }
  }

  // Pick multiple images from gallery
  Future<List<File>> pickMultipleImagesFromGallery() async {
    try {
      final ImagePicker picker = ImagePicker();
      final List<XFile> images = await picker.pickMultiImage(
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 80,
      );
      return images.map((image) => File(image.path)).toList();
    } catch (e) {
      throw Exception('Failed to pick images: $e');
    }
  }

  /// Extracts the Cloudinary public ID from a secure URL.
  String _extractPublicId(String imageUrl) {
    try {
      final uri = Uri.parse(imageUrl);
      final pathSegments = uri.pathSegments;
      final uploadIndex = pathSegments.indexOf('upload');
      if (uploadIndex == -1 || uploadIndex >= pathSegments.length - 1) {
        return p.basenameWithoutExtension(uri.path);
      }
      int startIndex = uploadIndex + 1;
      if (startIndex < pathSegments.length &&
          pathSegments[startIndex].startsWith('v') &&
          int.tryParse(pathSegments[startIndex].substring(1)) != null) {
        startIndex++;
      }
      final publicIdWithExt = pathSegments.sublist(startIndex).join('/');
      return p.withoutExtension(publicIdWithExt);
    } catch (_) {
      return p.basenameWithoutExtension(imageUrl);
    }
  }

  // Delete image from Cloudinary
  Future<void> deleteImage(String imageUrl) async {
    try {
      print('Delete image manually: $imageUrl');
    } catch (e) {
      print(e);
    }
  }
}
