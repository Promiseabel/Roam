import 'dart:convert';

import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';
import 'package:roam/features/profile/data/repositories/profile_repository.dart';
import 'package:roam/features/profile/logic/profile_state.dart';

/// Manages the current user's profile state with local persistence.
@injectable
class ProfileCubit extends HydratedCubit<ProfileState> {
  ProfileCubit(this._profileRepository) : super(const ProfileState.initial());

  final ProfileRepository _profileRepository;

  /// Loads the profile for [uid].
  Future<void> load(String uid) async {
    emit(const ProfileState.loading());
    try {
      final profile = await _profileRepository.getProfile(uid);
      emit(ProfileState.loaded(profile: profile));
    } on AppException catch (e) {
      AppLogger.error(
        'ProfileCubit.load failed: ${e.userFriendlyMessage}',
        tag: 'ProfileCubit',
        error: e,
      );
      emit(ProfileState.error(e.userFriendlyMessage));
    }
  }

  /// Refreshes the profile after an edit.
  Future<void> refresh(String uid) async {
    try {
      final profile = await _profileRepository.getProfile(uid);
      emit(ProfileState.loaded(profile: profile));
    } on AppException catch (e) {
      AppLogger.error(
        'ProfileCubit.refresh failed: ${e.userFriendlyMessage}',
        tag: 'ProfileCubit',
        error: e,
      );
      emit(ProfileState.error(e.userFriendlyMessage));
    }
  }

  // ── HydratedCubit serialization ──────────────────────────────────────────

  @override
  ProfileState? fromJson(Map<String, dynamic> json) {
    try {
      final type = json['type'] as String?;
      if (type == 'loaded' && json['profile'] != null) {
        final profile = UserModel.fromJson(
          jsonDecode(json['profile'] as String) as Map<String, dynamic>,
        );
        return ProfileState.loaded(profile: profile);
      }
    } on Exception catch (e) {
      AppLogger.error(
        'ProfileCubit.fromJson failed: $e',
        tag: 'ProfileCubit',
        error: e,
      );
    }
    return null;
  }

  @override
  Map<String, dynamic>? toJson(ProfileState state) {
    return state.maybeWhen(
      loaded: (profile) => {
        'type': 'loaded',
        'profile': jsonEncode(profile.toJson()),
      },
      orElse: () => null,
    );
  }
}
