import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:roam/core/constants/app_constants.dart';
import 'package:roam/core/enums/vibe_type.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/permission_service.dart';
import 'package:roam/core/services/storage_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/data/repositories/auth_repository.dart';
import 'package:roam/features/onboarding/logic/auth_cubit.dart';
import 'package:roam/features/onboarding/logic/auth_state.dart';
import 'package:roam/features/onboarding/logic/onboarding_state.dart';

/// Manages the onboarding flow: name, photo, vibe selection, and permissions.
///
/// Tracks user input across multiple onboarding screens and persists
/// everything to Firestore + Storage on [completeOnboarding].
@lazySingleton
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(
    this._authRepository,
    this._permissionService,
    this._storageService,
    this._authCubit,
  ) : super(const OnboardingState.initial());

  final AuthRepository _authRepository;
  final PermissionService _permissionService;
  final StorageService _storageService;
  final AuthCubit _authCubit;

  // ── Internal tracking fields ────────────────────────────────────────────

  String _firstName = '';
  File? _photoFile;
  final Set<VibeType> _selectedVibes = {};
  bool _locationGranted = false;
  bool _notificationsGranted = false;

  // ── Public getters ──────────────────────────────────────────────────────

  /// The user's first name.
  String get firstName => _firstName;

  /// The selected photo file, or null.
  File? get photoFile => _photoFile;

  /// The set of selected vibes.
  Set<VibeType> get selectedVibes => Set.unmodifiable(_selectedVibes);

  /// Whether location permission has been granted.
  bool get locationGranted => _locationGranted;

  /// Whether notification permission has been granted.
  bool get notificationsGranted => _notificationsGranted;

  /// Whether the name + photo step is valid (name 1-20 chars, photo set).
  bool get isProfileStepValid =>
      _firstName.trim().isNotEmpty &&
      _firstName.trim().length <= AppConstants.maxFirstNameLength &&
      _photoFile != null;

  /// Whether the vibe selection step is valid (min 2 vibes).
  bool get isVibeStepValid => _selectedVibes.length >= 2;

  /// Whether the permissions step is valid (location required).
  bool get isPermissionsStepValid => _locationGranted;

  // ── Methods ─────────────────────────────────────────────────────────────

  /// Sets the user's first name.
  // ignore: use_setters_to_change_properties
  void setName(String name) {
    _firstName = name;
  }

  /// Sets the user's profile photo file.
  // ignore: use_setters_to_change_properties
  void setPhoto(File file) {
    _photoFile = file;
  }

  /// Toggles a vibe in the selection set.
  ///
  /// Adds if not present (up to [AppConstants.maxVibes]).
  /// Removes if already selected.
  void toggleVibe(VibeType vibe) {
    if (_selectedVibes.contains(vibe)) {
      _selectedVibes.remove(vibe);
    } else if (_selectedVibes.length < AppConstants.maxVibes) {
      _selectedVibes.add(vibe);
    }
  }

  /// Atomically replaces the entire vibe selection set.
  ///
  /// Use this instead of multiple [toggleVibe] calls when syncing from a
  /// screen that manages its own local selection state.
  void setVibes(Set<VibeType> vibes) {
    _selectedVibes
      ..clear()
      ..addAll(vibes.take(AppConstants.maxVibes));
  }

  /// Requests location permission via [PermissionService].
  Future<void> requestLocationPermission() async {
    final status = await _permissionService.requestLocationPermission();
    _locationGranted = status.isGranted || status.isLimited;
    AppLogger.info(
      'Location granted: $_locationGranted',
      tag: 'OnboardingCubit',
    );
  }

  /// Requests notification permission via [PermissionService].
  Future<void> requestNotificationPermission() async {
    final status = await _permissionService.requestNotificationPermission();
    _notificationsGranted = status.isGranted || status.isProvisional;
    AppLogger.info(
      'Notifications granted: $_notificationsGranted',
      tag: 'OnboardingCubit',
    );
  }

  /// Debug-only: force location granted for simulator testing.
  void debugSetLocationGranted() {
    assert(kDebugMode, 'debugSetLocationGranted is debug-only');
    if (!kDebugMode) return;
    _locationGranted = true;
  }

  /// Resets all internal state for a fresh onboarding session.
  ///
  /// Call on sign-out to prevent state leaking between user sessions.
  void reset() {
    _firstName = '';
    _photoFile = null;
    _selectedVibes.clear();
    _locationGranted = false;
    _notificationsGranted = false;
    emit(const OnboardingState.initial());
  }

  /// Completes onboarding by uploading the photo and updating the user doc.
  ///
  /// Validates all required fields, uploads the photo to Storage, updates
  /// the Firestore user document with name/photo/vibes/isOnboarded, then
  /// refreshes [AuthCubit] so the auth guard redirects to `/discover`.
  Future<void> completeOnboarding() async {
    // ── Validation ──────────────────────────────────────────────────────
    final trimmedName = _firstName.trim();
    if (trimmedName.isEmpty ||
        trimmedName.length > AppConstants.maxFirstNameLength) {
      emit(const OnboardingState.error('Please enter a valid name.'));
      return;
    }
    if (_photoFile == null) {
      emit(const OnboardingState.error('Please select a profile photo.'));
      return;
    }
    if (_selectedVibes.length < 2) {
      emit(const OnboardingState.error('Please select at least 2 vibes.'));
      return;
    }
    if (!_locationGranted) {
      emit(
        const OnboardingState.error('Location permission is required.'),
      );
      return;
    }

    emit(const OnboardingState.saving());

    try {
      // Get the current user's UID from AuthCubit state.
      final uid = _authCubit.state.maybeWhen(
        authenticated: (user) => user.uid,
        orElse: () => null,
      );

      if (uid == null) {
        emit(const OnboardingState.error('Not authenticated.'));
        return;
      }

      // Upload profile photo to Firebase Storage.
      final photoUrl = await _storageService.uploadProfilePhoto(
        uid,
        _photoFile!,
      );

      // Update Firestore user document.
      await _authRepository.updateCurrentUser({
        'firstName': trimmedName,
        'photoUrl': photoUrl,
        'vibes': _selectedVibes.map((v) => v.name).toList(),
        'isOnboarded': true,
      });

      // Refresh AuthCubit so the auth guard picks up isOnboarded = true.
      await _authCubit.checkAuthStatus();

      emit(const OnboardingState.complete());

      AppLogger.info(
        'Onboarding completed for user: $uid',
        tag: 'OnboardingCubit',
      );
    } on AppException catch (e) {
      AppLogger.error(
        'completeOnboarding failed: ${e.userFriendlyMessage}',
        tag: 'OnboardingCubit',
        error: e,
      );
      emit(OnboardingState.error(e.userFriendlyMessage));
    } on Exception catch (e) {
      AppLogger.error(
        'completeOnboarding unexpected error: $e',
        tag: 'OnboardingCubit',
        error: e,
      );
      emit(
        const OnboardingState.error(
          'Something went wrong. Please try again.',
        ),
      );
    }
  }
}
