import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';

part 'auth_state.freezed.dart';

/// Authentication state for the Roam app.
///
/// Six distinct states matching the SDD Section 9.1 specification.
@freezed
sealed class AuthState with _$AuthState {
  /// App just launched, auth status not yet determined.
  const factory AuthState.initial() = _Initial;

  /// OTP code has been sent; waiting for user to enter it.
  const factory AuthState.codeSent({
    required String verificationId,
  }) = _CodeSent;

  /// OTP is being verified against Firebase Auth.
  const factory AuthState.verifying() = _Verifying;

  /// User is signed in with a valid session.
  const factory AuthState.authenticated({
    required UserModel user,
  }) = _Authenticated;

  /// No active session.
  const factory AuthState.unauthenticated() = _Unauthenticated;

  /// An error occurred during authentication.
  const factory AuthState.error(String message) = _Error;
}
