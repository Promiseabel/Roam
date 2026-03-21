import 'package:freezed_annotation/freezed_annotation.dart';

part 'privacy_state.freezed.dart';

/// States for privacy settings.
@freezed
sealed class PrivacyState with _$PrivacyState {
  const factory PrivacyState.initial() = _Initial;
  const factory PrivacyState.loading() = _Loading;
  const factory PrivacyState.loaded({
    required String waveFilter,
    required List<String> allowedVibes,
  }) = _Loaded;
  const factory PrivacyState.saving({
    required String waveFilter,
    required List<String> allowedVibes,
  }) = _Saving;
  const factory PrivacyState.error(String message) = _Error;
}
