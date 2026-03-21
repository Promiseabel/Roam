import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';

part 'profile_state.freezed.dart';

/// States for profile viewing.
@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _Initial;
  const factory ProfileState.loading() = _Loading;
  const factory ProfileState.loaded({required UserModel profile}) = _Loaded;
  const factory ProfileState.error(String message) = _Error;
}
