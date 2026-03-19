import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';

/// Wraps Firebase Storage for file upload operations.
@lazySingleton
class StorageService {
  StorageService(this._firebaseService);

  final FirebaseService _firebaseService;

  FirebaseStorage get _storage => _firebaseService.storage;

  /// Uploads a profile photo for the given `uid`.
  ///
  /// Stores the file at `users/{uid}/profile/photo.jpg` and returns the
  /// public download URL.
  ///
  /// Throws [AppException] on failure.
  // Maximum allowed file size for profile photos (5 MB).
  static const int _maxPhotoBytes = 5 * 1024 * 1024;

  Future<String> uploadProfilePhoto(String uid, File file) async {
    try {
      final fileSize = file.lengthSync();
      if (fileSize > _maxPhotoBytes) {
        throw const AppException.validation(
          message: 'Photo is too large. Please choose a smaller image.',
        );
      }

      AppLogger.info(
        'Uploading profile photo for user: $uid (${fileSize ~/ 1024} KB)',
        tag: 'StorageService',
      );

      final ref = _storage.ref().child('users/$uid/profile/photo.jpg');
      final uploadTask = await ref.putFile(
        file,
        SettableMetadata(contentType: 'image/jpeg'),
      );

      final downloadUrl = await uploadTask.ref.getDownloadURL();

      AppLogger.info(
        'Profile photo uploaded for user: $uid',
        tag: 'StorageService',
      );

      return downloadUrl;
    } on FirebaseException catch (e) {
      AppLogger.error(
        'uploadProfilePhoto failed: ${e.message}',
        tag: 'StorageService',
        error: e,
      );
      throw AppException.server(
        message: e.message ?? 'Failed to upload photo.',
      );
    } on Exception catch (e) {
      AppLogger.error(
        'uploadProfilePhoto unexpected error: $e',
        tag: 'StorageService',
        error: e,
      );
      throw const AppException.unknown(
        message: 'Failed to upload photo. Please try again.',
      );
    }
  }
}
