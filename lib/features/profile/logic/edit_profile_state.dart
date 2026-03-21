import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';

part 'edit_profile_state.freezed.dart';

/// States for profile editing.
@freezed
sealed class EditProfileState with _$EditProfileState {
  const factory EditProfileState.initial({
    required UserModel profile,
    String? editedName,
    @JsonKey(includeFromJson: false, includeToJson: false) File? photoFile,
    String? bannerUrl,
    @JsonKey(includeFromJson: false, includeToJson: false) File? bannerFile,
    @Default([]) List<String> selectedVibes,
    @Default(false) bool hasChanges,
  }) = EditProfileInitial;
  const factory EditProfileState.saving() = _Saving;
  const factory EditProfileState.saved() = _Saved;
  const factory EditProfileState.error(String message) = _EditError;
}
