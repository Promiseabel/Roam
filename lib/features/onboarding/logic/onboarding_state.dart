import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_state.freezed.dart';

/// State for the onboarding flow (name, photo, vibes, permissions).
@freezed
sealed class OnboardingState with _$OnboardingState {
  /// Initial state — user is filling out onboarding steps.
  const factory OnboardingState.initial() = _Initial;

  /// Onboarding data is being saved to Firestore / Storage.
  const factory OnboardingState.saving() = _Saving;

  /// Onboarding completed successfully.
  const factory OnboardingState.complete() = _Complete;

  /// An error occurred during onboarding.
  const factory OnboardingState.error(String message) = _Error;
}
