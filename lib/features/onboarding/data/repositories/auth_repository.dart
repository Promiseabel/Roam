import 'package:roam/features/onboarding/data/models/user_model.dart';

/// Abstract interface for authentication operations.
///
/// Implementations handle Firebase Auth + Firestore user document management.
abstract class AuthRepository {
  /// Sends an OTP verification code to [phoneNumber].
  ///
  /// Returns the verification ID on success, or throws on failure.
  Future<String> sendVerificationCode(String phoneNumber);

  /// Verifies the OTP [smsCode] against the [verificationId].
  ///
  /// Creates a user document in Firestore if this is the first sign-in.
  /// Returns the authenticated [UserModel].
  Future<UserModel> verifyOtp({
    required String verificationId,
    required String smsCode,
  });

  /// Returns the current user's [UserModel] from Firestore, or `null`.
  Future<UserModel?> getCurrentUser();

  /// Signs out the current user.
  Future<void> signOut();

  /// Deletes the current user's account and Firestore document.
  Future<void> deleteAccount();

  /// Updates the current user's profile fields in Firestore.
  ///
  /// Accepts a map of field names to values. Uses server timestamp for
  /// `updatedAt`.
  Future<UserModel> updateCurrentUser(Map<String, dynamic> fields);

  /// Signs in anonymously for debug bypass on simulators.
  ///
  /// Creates a Firestore user document if needed and returns the [UserModel].
  Future<UserModel> debugSignIn();

  /// Stream of the current user's profile document.
  Stream<UserModel?> watchCurrentUser();
}
