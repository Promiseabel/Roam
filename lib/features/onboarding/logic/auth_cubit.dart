import 'dart:convert';

import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';
import 'package:roam/features/onboarding/data/repositories/auth_repository.dart';
import 'package:roam/features/onboarding/logic/auth_state.dart';

/// Manages authentication state across the Roam app.
///
/// Extends [HydratedCubit] to persist the authenticated state locally,
/// so users see their cached session on app reopen before live data streams in.
@lazySingleton
class AuthCubit extends HydratedCubit<AuthState> {
  AuthCubit(this._authRepository) : super(const AuthState.initial());

  final AuthRepository _authRepository;

  /// Checks the current auth status on app startup.
  ///
  /// If a Firebase user exists, fetches the Firestore profile.
  /// Otherwise, emits [AuthState.unauthenticated].
  Future<void> checkAuthStatus() async {
    try {
      final user = await _authRepository.getCurrentUser();
      if (user != null) {
        emit(AuthState.authenticated(user: user));
      } else {
        emit(const AuthState.unauthenticated());
      }
    } on AppException catch (e) {
      AppLogger.error(
        'checkAuthStatus failed: ${e.userFriendlyMessage}',
        tag: 'AuthCubit',
        error: e,
      );
      emit(const AuthState.unauthenticated());
    }
  }

  /// Sends a phone verification code to [phoneNumber].
  ///
  /// On success, emits [AuthState.codeSent] with the verification ID.
  /// If auto-verified (empty verification ID), fetches the user profile.
  Future<void> sendVerificationCode(String phoneNumber) async {
    emit(const AuthState.initial());

    try {
      final verificationId =
          await _authRepository.sendVerificationCode(phoneNumber);

      if (verificationId.isEmpty) {
        // Auto-verified — fetch user profile directly.
        await _fetchAndEmitUser();
        return;
      }

      emit(AuthState.codeSent(verificationId: verificationId));
    } on AppException catch (e) {
      AppLogger.error(
        'sendVerificationCode failed: ${e.userFriendlyMessage}',
        tag: 'AuthCubit',
        error: e,
      );
      emit(AuthState.error(e.userFriendlyMessage));
    }
  }

  /// Verifies the OTP [smsCode] against [verificationId].
  ///
  /// On success, emits [AuthState.authenticated] with the user profile.
  Future<void> verifyOtp({
    required String verificationId,
    required String smsCode,
  }) async {
    emit(const AuthState.verifying());

    try {
      final user = await _authRepository.verifyOtp(
        verificationId: verificationId,
        smsCode: smsCode,
      );

      emit(AuthState.authenticated(user: user));
      AppLogger.info(
        'User authenticated: ${user.uid}',
        tag: 'AuthCubit',
      );
    } on AppException catch (e) {
      AppLogger.error(
        'verifyOtp failed: ${e.userFriendlyMessage}',
        tag: 'AuthCubit',
        error: e,
      );
      emit(AuthState.error(e.userFriendlyMessage));
    }
  }

  /// Debug sign-in bypass for simulators that can't receive SMS.
  ///
  /// Signs in anonymously and creates a Firestore user document.
  Future<void> debugSignIn() async {
    emit(const AuthState.initial());

    try {
      final user = await _authRepository.debugSignIn();
      emit(AuthState.authenticated(user: user));
      AppLogger.info(
        'Debug sign-in successful: ${user.uid}',
        tag: 'AuthCubit',
      );
    } on AppException catch (e) {
      AppLogger.error(
        'debugSignIn failed: ${e.userFriendlyMessage}',
        tag: 'AuthCubit',
        error: e,
      );
      emit(AuthState.error(e.userFriendlyMessage));
    }
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    try {
      await _authRepository.signOut();
      emit(const AuthState.unauthenticated());
      AppLogger.info('User signed out', tag: 'AuthCubit');
    } on AppException catch (e) {
      AppLogger.error(
        'signOut failed: ${e.userFriendlyMessage}',
        tag: 'AuthCubit',
        error: e,
      );
      emit(AuthState.error(e.userFriendlyMessage));
    }
  }

  /// Deletes the current user's account.
  Future<void> deleteAccount() async {
    try {
      await _authRepository.deleteAccount();
      emit(const AuthState.unauthenticated());
      AppLogger.info('Account deleted', tag: 'AuthCubit');
    } on AppException catch (e) {
      AppLogger.error(
        'deleteAccount failed: ${e.userFriendlyMessage}',
        tag: 'AuthCubit',
        error: e,
      );
      emit(AuthState.error(e.userFriendlyMessage));
    }
  }

  /// Fetches the current user from the repository and emits authenticated.
  Future<void> _fetchAndEmitUser() async {
    final user = await _authRepository.getCurrentUser();
    if (user != null) {
      emit(AuthState.authenticated(user: user));
    } else {
      emit(const AuthState.unauthenticated());
    }
  }

  // ── HydratedCubit serialization ──────────────────────────────────────────

  @override
  AuthState? fromJson(Map<String, dynamic> json) {
    try {
      final type = json['type'] as String?;
      if (type == 'authenticated' && json['user'] != null) {
        final user = UserModel.fromJson(
          jsonDecode(json['user'] as String) as Map<String, dynamic>,
        );
        return AuthState.authenticated(user: user);
      }
      if (type == 'unauthenticated') {
        return const AuthState.unauthenticated();
      }
    } on Exception catch (e) {
      AppLogger.error(
        'AuthCubit.fromJson failed: $e',
        tag: 'AuthCubit',
        error: e,
      );
    }
    return null;
  }

  @override
  Map<String, dynamic>? toJson(AuthState state) {
    return state.maybeWhen(
      authenticated: (user) => {
        'type': 'authenticated',
        'user': jsonEncode(user.toJson()),
      },
      unauthenticated: () => {'type': 'unauthenticated'},
      orElse: () => null,
    );
  }
}
