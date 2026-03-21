import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/firebase_constants.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';
import 'package:roam/features/profile/data/repositories/profile_repository.dart';

/// Firestore + Cloud Storage implementation of [ProfileRepository].
@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._firebaseService);

  final FirebaseService _firebaseService;

  /// Maximum profile photo size: 5 MB.
  static const int _maxPhotoBytes = 5 * 1024 * 1024;

  /// Maximum banner photo size: 10 MB.
  static const int _maxBannerBytes = 10 * 1024 * 1024;

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _firebaseService.firestore
          .collection(FirebaseConstants.usersCollection);

  @override
  Future<UserModel> getProfile(String uid) async {
    try {
      final doc = await _usersRef.doc(uid).get();
      if (!doc.exists) {
        throw const AppException.notFound(message: 'User profile not found.');
      }
      return UserModelFirestore.fromFirestore(doc);
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      AppLogger.error(
        'getProfile failed: ${e.message}',
        tag: 'ProfileRepository',
        error: e,
      );
      throw AppException.server(
        message: e.message ?? 'Failed to fetch profile.',
      );
    }
  }

  @override
  Future<void> updateProfile(
    String uid,
    Map<String, dynamic> changes,
  ) async {
    try {
      final updateData = {
        ...changes,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      await _usersRef.doc(uid).update(updateData);

      AppLogger.info(
        'Profile updated for user: $uid',
        tag: 'ProfileRepository',
      );
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      AppLogger.error(
        'updateProfile failed: ${e.message}',
        tag: 'ProfileRepository',
        error: e,
      );
      throw AppException.server(
        message: e.message ?? 'Failed to update profile.',
      );
    }
  }

  @override
  Future<String> uploadProfilePhoto(String uid, File imageFile) async {
    try {
      final fileSize = imageFile.lengthSync();
      if (fileSize > _maxPhotoBytes) {
        throw const AppException.validation(
          message: 'Photo must be under 5 MB.',
        );
      }

      AppLogger.info(
        'Uploading profile photo for user: $uid (${fileSize ~/ 1024} KB)',
        tag: 'ProfileRepository',
      );

      final ref = _firebaseService.storage
          .ref()
          .child('users/$uid/profile/photo.jpg');
      final uploadTask = await ref.putFile(
        imageFile,
        SettableMetadata(contentType: 'image/jpeg'),
      );
      return uploadTask.ref.getDownloadURL();
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      AppLogger.error(
        'uploadProfilePhoto failed: ${e.message}',
        tag: 'ProfileRepository',
        error: e,
      );
      throw AppException.server(
        message: e.message ?? 'Failed to upload photo.',
      );
    }
  }

  @override
  Future<String> uploadBannerPhoto(String uid, File imageFile) async {
    try {
      final fileSize = imageFile.lengthSync();
      if (fileSize > _maxBannerBytes) {
        throw const AppException.validation(
          message: 'Banner image must be under 10 MB.',
        );
      }

      AppLogger.info(
        'Uploading banner photo for user: $uid (${fileSize ~/ 1024} KB)',
        tag: 'ProfileRepository',
      );

      final ref = _firebaseService.storage
          .ref()
          .child('users/$uid/profile/banner.jpg');
      final uploadTask = await ref.putFile(
        imageFile,
        SettableMetadata(contentType: 'image/jpeg'),
      );
      return uploadTask.ref.getDownloadURL();
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      AppLogger.error(
        'uploadBannerPhoto failed: ${e.message}',
        tag: 'ProfileRepository',
        error: e,
      );
      throw AppException.server(
        message: e.message ?? 'Failed to upload banner.',
      );
    }
  }

  @override
  Future<void> deleteAccount(String uid) async {
    try {
      // Soft-delete the Firestore document.
      await _usersRef.doc(uid).update({
        'deletedAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Sign out the user.
      await _firebaseService.auth.signOut();

      AppLogger.info(
        'Account soft-deleted and signed out: $uid',
        tag: 'ProfileRepository',
      );
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      AppLogger.error(
        'deleteAccount failed: ${e.message}',
        tag: 'ProfileRepository',
        error: e,
      );
      throw AppException.server(
        message: e.message ?? 'Failed to delete account.',
      );
    }
  }
}
