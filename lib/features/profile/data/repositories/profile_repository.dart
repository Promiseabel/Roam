import 'dart:io';

import 'package:roam/features/onboarding/data/models/user_model.dart';

/// Abstract interface for profile-specific operations.
///
/// Provides read/update for user profiles, photo/banner uploads,
/// and account deletion. Uses [UserModel] from onboarding.
abstract class ProfileRepository {
  /// Fetches the user profile by [uid].
  Future<UserModel> getProfile(String uid);

  /// Updates specific fields on the user document.
  Future<void> updateProfile(String uid, Map<String, dynamic> changes);

  /// Uploads a profile photo and returns the download URL.
  Future<String> uploadProfilePhoto(String uid, File imageFile);

  /// Uploads a banner photo and returns the download URL.
  Future<String> uploadBannerPhoto(String uid, File imageFile);

  /// Soft-deletes the user account and signs out.
  Future<void> deleteAccount(String uid);
}
