import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/firebase_constants.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/auth_service.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';
import 'package:roam/features/onboarding/data/repositories/auth_repository.dart';

/// Firestore-backed implementation of [AuthRepository].
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._authService, this._firebaseService);

  final AuthService _authService;
  final FirebaseService _firebaseService;

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _firebaseService.firestore
          .collection(FirebaseConstants.usersCollection);

  @override
  Future<String> sendVerificationCode(String phoneNumber) async {
    final result = await _authService.verifyPhoneNumber(phoneNumber);

    return switch (result) {
      CodeSentResult(:final verificationId) => verificationId,
      AutoVerifiedResult(:final credential) => () async {
          // Auto-verified — sign in immediately and return empty string
          // to signal that OTP entry is not needed.
          await _authService.signInWithCredential(credential);
          return '';
        }(),
      VerificationFailedResult(:final message) =>
        throw AppException.auth(message: message),
    };
  }

  @override
  Future<UserModel> verifyOtp({
    required String verificationId,
    required String smsCode,
  }) async {
    try {
      final credential = _authService.createCredential(
        verificationId: verificationId,
        smsCode: smsCode,
      );

      final userCredential =
          await _authService.signInWithCredential(credential);
      final firebaseUser = userCredential.user;

      if (firebaseUser == null) {
        throw const AppException.auth(message: 'Sign-in returned no user.');
      }

      // Check if user document already exists.
      final docSnap = await _usersRef.doc(firebaseUser.uid).get();

      if (docSnap.exists) {
        AppLogger.info(
          'Existing user signed in: ${firebaseUser.uid}',
          tag: 'AuthRepository',
        );
        return UserModelFirestore.fromFirestore(docSnap);
      }

      // First-time sign-in — create user document.
      final newUser = UserModel(
        uid: firebaseUser.uid,
        firstName: '',
        phoneNumber: firebaseUser.phoneNumber ?? '',
        createdAt: DateTime.now(), // Placeholder; Firestore uses serverTimestamp
        updatedAt: DateTime.now(),
      );

      await _usersRef.doc(firebaseUser.uid).set(newUser.toFirestore());

      // Read back to get server-resolved timestamps.
      final createdDoc = await _usersRef.doc(firebaseUser.uid).get();

      AppLogger.info(
        'New user created: ${firebaseUser.uid}',
        tag: 'AuthRepository',
      );

      return UserModelFirestore.fromFirestore(createdDoc);
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      AppLogger.error(
        'verifyOtp Firestore error: ${e.message}',
        tag: 'AuthRepository',
        error: e,
      );
      throw AppException.server(message: e.message ?? 'Server error.');
    } on Exception catch (e) {
      AppLogger.error(
        'verifyOtp unexpected error: $e',
        tag: 'AuthRepository',
        error: e,
      );
      throw const AppException.unknown(
        message: 'An unexpected error occurred.',
      );
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final firebaseUser = _authService.currentUser;
    if (firebaseUser == null) return null;

    try {
      final doc = await _usersRef.doc(firebaseUser.uid).get();
      if (!doc.exists) return null;
      return UserModelFirestore.fromFirestore(doc);
    } on FirebaseException catch (e) {
      AppLogger.error(
        'getCurrentUser error: ${e.message}',
        tag: 'AuthRepository',
        error: e,
      );
      throw AppException.server(message: e.message ?? 'Failed to fetch user.');
    }
  }

  @override
  Stream<UserModel?> watchCurrentUser() {
    final firebaseUser = _authService.currentUser;
    if (firebaseUser == null) return Stream.value(null);

    return _usersRef.doc(firebaseUser.uid).snapshots().map((doc) {
      if (!doc.exists) return null;
      return UserModelFirestore.fromFirestore(doc);
    });
  }

  @override
  Future<void> signOut() async {
    await _authService.signOut();
  }

  @override
  Future<void> deleteAccount() async {
    final firebaseUser = _authService.currentUser;
    if (firebaseUser == null) {
      throw const AppException.auth(message: 'No user signed in.');
    }

    try {
      // Soft-delete the Firestore document.
      await _usersRef.doc(firebaseUser.uid).update({
        'deletedAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Delete the Firebase Auth account.
      await _authService.deleteAccount();

      AppLogger.info(
        'Account deleted: ${firebaseUser.uid}',
        tag: 'AuthRepository',
      );
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      AppLogger.error(
        'deleteAccount Firestore error: ${e.message}',
        tag: 'AuthRepository',
        error: e,
      );
      throw AppException.server(
        message: e.message ?? 'Failed to delete account.',
      );
    }
  }
}
