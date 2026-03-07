import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final storageServiceProvider = Provider((ref) => StorageService());

/// Handles uploading files (like profile pictures) to Firebase Storage
class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Uploads a profile picture for a given user ID and returns the download URL
  Future<String> uploadProfilePicture(String userId, File imageFile) async {
    try {
      // Create a reference to 'profile_pictures/<userId>.jpg'
      final ref = _storage.ref().child('profile_pictures').child('$userId.jpg');

      // Upload the file
      final uploadTask = await ref.putFile(
        imageFile,
        SettableMetadata(contentType: 'image/jpeg'),
      );

      // Return the download URL
      return await uploadTask.ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to upload profile picture: $e');
    }
  }
}
