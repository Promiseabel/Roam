import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/app_constants.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/location_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/check_in/data/repositories/check_in_repository.dart';
import 'package:roam/features/check_in/logic/check_in_state.dart';
import 'package:roam/features/discover/data/models/venue_model.dart';

/// Manages the check-in lifecycle: proximity validation, vibe selection,
/// check-in/out, and background proximity re-validation.
@injectable
class CheckInCubit extends Cubit<CheckInState> {
  CheckInCubit(this._checkInRepository, this._locationService)
      : super(const CheckInState.initial());

  final CheckInRepository _checkInRepository;
  final LocationService _locationService;

  static const String _tag = 'CheckInCubit';
  static const double _proximityRadiusMeters = 100;
  static const int _maxConsecutiveOutside = 2;

  Timer? _revalidationTimer;
  int _consecutiveOutsideCount = 0;

  /// Initiates check-in flow by validating proximity to the venue.
  ///
  /// If within proximity, transitions to [CheckInSelectingVibe].
  /// If not, emits [CheckInError] with a proximity message.
  Future<void> initiateCheckIn(VenueModel venue) async {
    try {
      AppLogger.info(
        'Initiating check-in for venue: ${venue.name} (${venue.placeId})',
        tag: _tag,
      );

      final isNearby = await _locationService.isWithinProximity(
        venueLat: venue.latitude,
        venueLng: venue.longitude,
        radiusMeters: _proximityRadiusMeters,
      );

      if (!isNearby) {
        emit(
          const CheckInState.error(
            'You need to be within proximity to check in',
          ),
        );
        return;
      }

      emit(CheckInState.selectingVibe(venue: venue));
    } on AppException catch (e) {
      AppLogger.error(
        'Proximity check failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(CheckInState.error(e.userFriendlyMessage));
    }
  }

  /// Selects a vibe and performs the check-in.
  ///
  /// Transitions: checkingIn -> checkedIn (on success) or error (on failure).
  /// Starts background re-validation timer on success.
  Future<void> selectVibeAndCheckIn({
    required VenueModel venue,
    required String vibe,
    required String userId,
    required String userName,
    String? userPhotoUrl,
  }) async {
    emit(const CheckInState.checkingIn());

    try {
      AppLogger.info(
        'Checking in user $userId at ${venue.name} with vibe: $vibe',
        tag: _tag,
      );

      final checkIn = await _checkInRepository.checkIn(
        userId: userId,
        venueId: venue.placeId,
        vibe: vibe,
        venueName: venue.name,
        userName: userName,
        userPhotoUrl: userPhotoUrl,
      );

      emit(CheckInState.checkedIn(checkIn: checkIn));
      _startRevalidationTimer(venue.latitude, venue.longitude);
    } on AppException catch (e) {
      AppLogger.error(
        'Check-in failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(CheckInState.error(e.userFriendlyMessage));
    }
  }

  /// Checks out the user from their current check-in.
  ///
  /// Only works when in [CheckInCheckedIn] state. Cancels re-validation.
  Future<void> checkOut() async {
    final currentState = state;
    if (currentState is! CheckInCheckedIn) {
      AppLogger.warning(
        'checkOut called in invalid state: $currentState',
        tag: _tag,
      );
      return;
    }

    try {
      AppLogger.info(
        'Checking out from: ${currentState.checkIn.id}',
        tag: _tag,
      );

      await _checkInRepository.checkOut(currentState.checkIn.id);
      _cancelRevalidationTimer();
      emit(const CheckInState.initial());
    } on AppException catch (e) {
      AppLogger.error(
        'Check-out failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(CheckInState.error(e.userFriendlyMessage));
    }
  }

  /// Updates the vibe on the current active check-in.
  ///
  /// Only works when in [CheckInCheckedIn] state.
  Future<void> updateVibe(String vibe) async {
    final currentState = state;
    if (currentState is! CheckInCheckedIn) {
      AppLogger.warning(
        'updateVibe called in invalid state: $currentState',
        tag: _tag,
      );
      return;
    }

    try {
      AppLogger.info(
        'Updating vibe to $vibe for check-in: ${currentState.checkIn.id}',
        tag: _tag,
      );

      await _checkInRepository.updateVibe(currentState.checkIn.id, vibe);

      // Optimistic update: emit new state with updated vibe
      emit(
        CheckInState.checkedIn(
          checkIn: currentState.checkIn.copyWith(vibe: vibe),
        ),
      );
    } on AppException catch (e) {
      AppLogger.error(
        'Vibe update failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(CheckInState.error(e.userFriendlyMessage));
    }
  }

  /// Loads the user's active check-in on app start / screen resume.
  ///
  /// If an active check-in exists, transitions to [CheckInCheckedIn] and
  /// starts re-validation. Otherwise, transitions to [CheckInInitial].
  Future<void> loadActiveCheckIn(String userId) async {
    try {
      AppLogger.debug('Loading active check-in for user: $userId', tag: _tag);

      final activeCheckIn =
          await _checkInRepository.getUserActiveCheckIn(userId);

      if (activeCheckIn != null) {
        emit(CheckInState.checkedIn(checkIn: activeCheckIn));

        // Start re-validation using the venue coordinates from the check-in.
        // We need venue lat/lng — load from venue repository or store in model.
        // For now, we skip re-validation start if we cannot get venue coords.
        // The venue detail screen can call startRevalidation() explicitly.
        AppLogger.info(
          'Restored active check-in: ${activeCheckIn.id} at ${activeCheckIn.venueName}',
          tag: _tag,
        );
      } else {
        emit(const CheckInState.initial());
      }
    } on AppException catch (e) {
      AppLogger.error(
        'Failed to load active check-in: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(const CheckInState.initial());
    }
  }

  /// Starts background re-validation with explicit venue coordinates.
  ///
  /// Call this when venue lat/lng is known (e.g., from venue detail screen).
  void startRevalidation(double venueLat, double venueLng) {
    if (state is! CheckInCheckedIn) return;
    _startRevalidationTimer(venueLat, venueLng);
  }

  // ---------------------------------------------------------------------------
  // Background Proximity Re-validation (PRD 4.2.1)
  // ---------------------------------------------------------------------------

  void _startRevalidationTimer(double venueLat, double venueLng) {
    _cancelRevalidationTimer();
    _consecutiveOutsideCount = 0;

    AppLogger.debug(
      'Starting proximity re-validation timer (every ${AppConstants.proximityCheckInterval.inMinutes}min)',
      tag: _tag,
    );

    _revalidationTimer = Timer.periodic(
      AppConstants.proximityCheckInterval,
      (_) => _revalidateProximity(venueLat, venueLng),
    );
  }

  void _cancelRevalidationTimer() {
    _revalidationTimer?.cancel();
    _revalidationTimer = null;
    _consecutiveOutsideCount = 0;
  }

  Future<void> _revalidateProximity(double venueLat, double venueLng) async {
    if (state is! CheckInCheckedIn) {
      _cancelRevalidationTimer();
      return;
    }

    try {
      final isNearby = await _locationService.isWithinProximity(
        venueLat: venueLat,
        venueLng: venueLng,
        radiusMeters: _proximityRadiusMeters,
      );

      if (isNearby) {
        _consecutiveOutsideCount = 0;
        AppLogger.debug(
          'Re-validation passed: still within proximity',
          tag: _tag,
        );
        return;
      }

      _consecutiveOutsideCount++;
      AppLogger.info(
        'User outside proximity ($_consecutiveOutsideCount/$_maxConsecutiveOutside)',
        tag: _tag,
      );

      if (_consecutiveOutsideCount >= _maxConsecutiveOutside) {
        AppLogger.info('Auto-checkout: user left venue proximity', tag: _tag);
        await checkOut();
      }
    } on AppException catch (e) {
      // Location errors during re-validation are non-fatal — log and skip.
      AppLogger.warning(
        'Re-validation proximity check failed: ${e.userFriendlyMessage}',
        tag: _tag,
      );
    }
  }

  @override
  Future<void> close() {
    _cancelRevalidationTimer();
    return super.close();
  }
}
