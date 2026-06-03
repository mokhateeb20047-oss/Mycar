import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

/// Handles uploading license images to Firebase Storage.
class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Upload a license image (front or back) for a user.
  ///
  /// Stores at: `licenses/{userId}/{side}.jpg`
  /// Returns the download URL on success.
  Future<String> uploadLicenseImage({
    required String userId,
    required File imageFile,
    required String side, // 'front' or 'back'
  }) async {
    try {
      final ref = _storage.ref().child('licenses/$userId/$side.jpg');

      final uploadTask = await ref.putFile(
        imageFile,
        SettableMetadata(contentType: 'image/jpeg'),
      );

      final downloadUrl = await uploadTask.ref.getDownloadURL();
      return downloadUrl;
    } on FirebaseException catch (e) {
      throw 'Failed to upload license image: ${e.message}';
    }
  }

  /// Delete license images for a user.
  Future<void> deleteLicenseImages(String userId) async {
    try {
      final frontRef = _storage.ref().child('licenses/$userId/front.jpg');
      final backRef = _storage.ref().child('licenses/$userId/back.jpg');

      await Future.wait([
        frontRef.delete().catchError((_) {}),
        backRef.delete().catchError((_) {}),
      ]);
    } catch (_) {
      // Silently ignore if files don't exist
    }
  }
}
