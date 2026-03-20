import 'package:roam/features/check_in/data/models/check_in_model.dart';

/// Abstract interface for check-in data access.
///
/// Manages venue check-ins with single-active enforcement.
abstract class CheckInRepository {
  /// Returns a real-time stream of active check-ins at a venue.
  ///
  /// Filters: venueId matches, status == 'active', deletedAt == null.
  /// Ordered by checkedInAt descending.
  Stream<List<CheckInModel>> getActiveCheckInsStream(String venueId);

  /// Returns the user's currently active check-in, or `null` if none.
  Future<CheckInModel?> getUserActiveCheckIn(String userId);

  /// Checks in a user at a venue.
  ///
  /// Runs in a transaction: soft-deletes any previous active check-in,
  /// then creates the new one. Enforces one active check-in per user.
  Future<CheckInModel> checkIn({
    required String userId,
    required String venueId,
    required String vibe,
    required String venueName,
    required String userName,
    String? userPhotoUrl,
    String? eventId,
  });

  /// Checks out a user by setting status to 'checkedOut'.
  Future<void> checkOut(String checkInId);

  /// Updates the vibe on an active check-in.
  Future<void> updateVibe(String checkInId, String vibe);

  /// Returns `true` if the user is within check-in proximity of the venue.
  ///
  /// Uses a 100m radius with 10m buffer. Throws `AppException.location`
  /// if GPS accuracy exceeds 65m.
  Future<bool> isWithinProximity(double venueLat, double venueLng);
}
