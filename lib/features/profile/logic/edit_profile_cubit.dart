import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';
import 'package:roam/features/profile/data/repositories/profile_repository.dart';
import 'package:roam/features/profile/logic/edit_profile_state.dart';

/// Manages profile editing form state and save operations.
@injectable
class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileCubit(this._profileRepository)
      : super(
          EditProfileState.initial(
            profile: UserModel(
              uid: '',
              firstName: '',
              phoneNumber: '',
              createdAt: DateTime.fromMillisecondsSinceEpoch(0),
              updatedAt: DateTime.fromMillisecondsSinceEpoch(0),
            ),
          ),
        );

  final ProfileRepository _profileRepository;

  /// Initializes the editing state with the current profile.
  void init(UserModel profile) {
    emit(
      EditProfileState.initial(
        profile: profile,
        selectedVibes: List<String>.from(profile.vibes),
      ),
    );
  }

  /// Updates the display name.
  void setName(String name) {
    final current = _currentInitial;
    if (current == null) return;

    emit(
      current.copyWith(
        editedName: name,
        hasChanges: true,
      ),
    );
  }

  /// Stores a photo file for upload on save.
  void setPhotoFile(File file) {
    final current = _currentInitial;
    if (current == null) return;

    emit(
      current.copyWith(
        photoFile: file,
        hasChanges: true,
      ),
    );
  }

  /// Sets a banner URL (for gradient presets).
  void setBannerUrl(String url) {
    final current = _currentInitial;
    if (current == null) return;

    emit(
      current.copyWith(
        bannerUrl: url,
        bannerFile: null,
        hasChanges: true,
      ),
    );
  }

  /// Stores a banner file for custom upload.
  void setBannerFile(File file) {
    final current = _currentInitial;
    if (current == null) return;

    emit(
      current.copyWith(
        bannerFile: file,
        bannerUrl: null,
        hasChanges: true,
      ),
    );
  }

  /// Toggles a vibe in the selection. Max 4 vibes.
  ///
  /// Returns `false` if attempting to add beyond the limit.
  bool toggleVibe(String vibe) {
    final current = _currentInitial;
    if (current == null) return false;

    final vibes = List<String>.from(current.selectedVibes);
    if (vibes.contains(vibe)) {
      vibes.remove(vibe);
    } else {
      if (vibes.length >= 4) return false;
      vibes.add(vibe);
    }

    emit(
      current.copyWith(
        selectedVibes: vibes,
        hasChanges: true,
      ),
    );
    return true;
  }

  /// Saves all pending changes: uploads photo/banner if changed,
  /// then updates Firestore.
  Future<void> saveChanges(String uid) async {
    final current = _currentInitial;
    if (current == null) return;

    emit(const EditProfileState.saving());

    try {
      final changes = <String, dynamic>{};

      // Upload profile photo if changed.
      if (current.photoFile != null) {
        final photoUrl = await _profileRepository.uploadProfilePhoto(
          uid,
          current.photoFile!,
        );
        changes['photoUrl'] = photoUrl;
      }

      // Upload banner if file provided.
      if (current.bannerFile != null) {
        final bannerUrl = await _profileRepository.uploadBannerPhoto(
          uid,
          current.bannerFile!,
        );
        changes['bannerUrl'] = bannerUrl;
      } else if (current.bannerUrl != null) {
        changes['bannerUrl'] = current.bannerUrl;
      }

      // Update name if edited.
      if (current.editedName != null &&
          current.editedName != current.profile.firstName) {
        changes['firstName'] = current.editedName;
      }

      // Update vibes if changed.
      if (current.selectedVibes != current.profile.vibes) {
        changes['vibes'] = current.selectedVibes;
      }

      if (changes.isNotEmpty) {
        await _profileRepository.updateProfile(uid, changes);
      }

      emit(const EditProfileState.saved());

      AppLogger.info(
        'Profile changes saved for user: $uid',
        tag: 'EditProfileCubit',
      );
    } on AppException catch (e) {
      AppLogger.error(
        'saveChanges failed: ${e.userFriendlyMessage}',
        tag: 'EditProfileCubit',
        error: e,
      );
      emit(EditProfileState.error(e.userFriendlyMessage));
    }
  }

  /// Returns the current state if it is [EditProfileInitial], or null.
  EditProfileInitial? get _currentInitial {
    final s = state;
    if (s is EditProfileInitial) return s;
    return null;
  }
}
