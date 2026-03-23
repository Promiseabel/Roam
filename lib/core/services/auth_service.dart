import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/emulator_service.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';

/// Verification callback result from [AuthService.verifyPhoneNumber].
sealed class PhoneVerificationResult {}

/// OTP code was sent successfully.
class CodeSentResult extends PhoneVerificationResult {
  CodeSentResult(this.verificationId);
  final String verificationId;
}

/// Phone was auto-verified (e.g. on Android with SMS retriever).
class AutoVerifiedResult extends PhoneVerificationResult {
  AutoVerifiedResult(this.credential);
  final PhoneAuthCredential credential;
}

/// Phone verification failed.
class VerificationFailedResult extends PhoneVerificationResult {
  VerificationFailedResult(this.message);
  final String message;
}

/// Masks a phone number for safe logging — shows country code + last 4 digits.
String _maskPhone(String phone) {
  if (phone.length <= 4) return '***';
  return '${phone.substring(0, phone.length - 4).replaceAll(RegExp('[0-9]'), '*')}${phone.substring(phone.length - 4)}';
}

/// Wraps [FirebaseAuth] for phone authentication.
///
/// Registered as a lazy singleton via injectable.
@lazySingleton
class AuthService {
  AuthService(this._firebaseService);

  final FirebaseService _firebaseService;

  FirebaseAuth get _auth => _firebaseService.auth;

  /// The currently signed-in Firebase user, or `null`.
  User? get currentUser => _auth.currentUser;

  /// Whether a user is currently signed in.
  bool get isAuthenticated => currentUser != null;

  /// Stream of auth state changes.
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Sends an OTP to [phoneNumber] and returns the result via a [Completer].
  ///
  /// The result is one of [CodeSentResult], [AutoVerifiedResult], or
  /// [VerificationFailedResult].
  ///
  /// In emulator mode, uses the Auth emulator REST API to avoid the native
  /// iOS phone verification flow which crashes on simulators (APNs unavailable).
  Future<PhoneVerificationResult> verifyPhoneNumber(String phoneNumber) async {
    if (EmulatorService.isEnabled) {
      return _verifyPhoneNumberViaEmulator(phoneNumber);
    }

    final completer = Completer<PhoneVerificationResult>();

    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (credential) {
          AppLogger.info(
            'Phone auto-verified for ${_maskPhone(phoneNumber)}',
            tag: 'AuthService',
          );
          if (!completer.isCompleted) {
            completer.complete(AutoVerifiedResult(credential));
          }
        },
        verificationFailed: (e) {
          AppLogger.error(
            'Phone verification failed: ${e.message}',
            tag: 'AuthService',
            error: e,
          );
          if (!completer.isCompleted) {
            completer.complete(
              VerificationFailedResult(
                e.message ?? 'Phone verification failed.',
              ),
            );
          }
        },
        codeSent: (verificationId, resendToken) {
          AppLogger.info(
            'OTP code sent for ${_maskPhone(phoneNumber)}',
            tag: 'AuthService',
          );
          if (!completer.isCompleted) {
            completer.complete(CodeSentResult(verificationId));
          }
        },
        codeAutoRetrievalTimeout: (verificationId) {
          AppLogger.debug(
            'Auto-retrieval timeout for ${_maskPhone(phoneNumber)}',
            tag: 'AuthService',
          );
          // Only complete if nothing else has completed yet.
          if (!completer.isCompleted) {
            completer.complete(CodeSentResult(verificationId));
          }
        },
      );
    } on FirebaseAuthException catch (e) {
      AppLogger.error(
        'verifyPhoneNumber error: ${e.message}',
        tag: 'AuthService',
        error: e,
      );
      if (!completer.isCompleted) {
        completer.complete(
          VerificationFailedResult(e.message ?? 'Verification failed.'),
        );
      }
    }

    return completer.future;
  }

  /// Emulator-mode phone verification bypass.
  ///
  /// The native iOS `verifyPhoneNumber` crashes on simulators because APNs
  /// and reCAPTCHA are unavailable. In emulator mode, we use
  /// `signInAnonymously` which works reliably on all platforms, then let
  /// the auth guard handle routing based on the Firestore user document.
  Future<PhoneVerificationResult> _verifyPhoneNumberViaEmulator(
    String phoneNumber,
  ) async {
    const tag = 'AuthService';

    try {
      // Sign in anonymously — works on all platforms without APNs.
      final result = await _auth.signInAnonymously();
      final uid = result.user?.uid;

      AppLogger.info(
        'Emulator: signed in anonymously as $uid '
        'for phone ${_maskPhone(phoneNumber)}',
        tag: tag,
      );

      if (uid == null) {
        return VerificationFailedResult(
          'Emulator: anonymous sign-in returned no user.',
        );
      }

      // Return empty CodeSentResult to signal auto-completion.
      // The AuthCubit treats empty verificationId as auto-verified
      // and calls _fetchAndEmitUser(), which reads the Firestore doc
      // for the now-authenticated user.
      return CodeSentResult('');
    } on Exception catch (e) {
      AppLogger.error(
        'Emulator phone verification failed: $e',
        tag: tag,
        error: e,
      );
      return VerificationFailedResult('Emulator auth failed: $e');
    }
  }

  /// Signs in with a phone auth credential (OTP + verificationId).
  ///
  /// Throws [AppException.auth] on failure.
  Future<UserCredential> signInWithCredential(
    PhoneAuthCredential credential,
  ) async {
    try {
      final result = await _auth.signInWithCredential(credential);
      AppLogger.info(
        'Signed in user: ${result.user?.uid}',
        tag: 'AuthService',
      );
      return result;
    } on FirebaseAuthException catch (e) {
      AppLogger.error(
        'signInWithCredential failed: ${e.message}',
        tag: 'AuthService',
        error: e,
      );
      throw AppException.auth(message: e.message ?? 'Sign-in failed.');
    }
  }

  /// Creates a [PhoneAuthCredential] from a verification ID and OTP code.
  PhoneAuthCredential createCredential({
    required String verificationId,
    required String smsCode,
  }) {
    return PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      AppLogger.info('User signed out', tag: 'AuthService');
    } on FirebaseAuthException catch (e) {
      AppLogger.error(
        'signOut failed: ${e.message}',
        tag: 'AuthService',
        error: e,
      );
      throw AppException.auth(message: e.message ?? 'Sign-out failed.');
    }
  }

  /// Signs in with test email/password for debug bypass (simulator can't
  /// receive SMS).
  ///
  /// Returns the [UserCredential] from email/password sign-in.
  /// Throws [AppException.auth] on failure.
  Future<UserCredential> debugSignIn() async {
    assert(kDebugMode, 'debugSignIn must only be called in debug mode');
    if (!kDebugMode) {
      throw const AppException.auth(message: 'Not available in release mode.');
    }
    const tag = 'AuthService';
    const email = 'roamtester@test.com';
    const password = 'RoamTest123!';
    try {
      final result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      AppLogger.info(
        'Debug sign-in: email user ${result.user?.uid}',
        tag: tag,
      );
      return result;
    } on FirebaseAuthException catch (e) {
      AppLogger.error(
        'Debug sign-in failed: ${e.message}',
        tag: tag,
        error: e,
      );
      throw AppException.auth(message: e.message ?? 'Debug sign-in failed.');
    }
  }

  /// Deletes the current user's Firebase Auth account.
  ///
  /// Throws [AppException.auth] if no user is signed in or deletion fails.
  Future<void> deleteAccount() async {
    final user = currentUser;
    if (user == null) {
      throw const AppException.auth(message: 'No user signed in.');
    }
    try {
      await user.delete();
      AppLogger.info('User account deleted: ${user.uid}', tag: 'AuthService');
    } on FirebaseAuthException catch (e) {
      AppLogger.error(
        'deleteAccount failed: ${e.message}',
        tag: 'AuthService',
        error: e,
      );
      throw AppException.auth(message: e.message ?? 'Account deletion failed.');
    }
  }
}
