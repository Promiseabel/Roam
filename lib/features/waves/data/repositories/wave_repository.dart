import 'package:roam/features/waves/data/models/wave_model.dart';

/// Abstract interface for wave data access.
///
/// Manages sending, receiving, and querying waves between users at venues.
/// Waves are ephemeral (2hr TTL for non-mutual), venue-scoped signals of
/// interest. Mutual waves unlock the ability to propose a Collab.
abstract class WaveRepository {
  /// Returns a real-time stream of waves received by [userId].
  ///
  /// Filters: toUserId == [userId], deletedAt == null.
  /// Ordered by createdAt descending.
  Stream<List<WaveModel>> getReceivedWavesStream(String userId);

  /// Returns a real-time stream of waves sent by [userId].
  ///
  /// Filters: fromUserId == [userId], deletedAt == null.
  /// Ordered by createdAt descending.
  Stream<List<WaveModel>> getSentWavesStream(String userId);

  /// Returns a real-time stream of mutual waves involving [userId].
  ///
  /// A mutual wave is one where status == 'mutual' and the user is either
  /// the sender or recipient. Uses two Firestore queries merged via rxdart
  /// since Firestore cannot OR across different fields.
  Stream<List<WaveModel>> getMutualWavesStream(String userId);

  /// Returns an existing non-expired, non-deleted wave between users at a venue.
  ///
  /// Checks both directions (A->B and B->A). Returns `null` if no active
  /// wave exists.
  Future<WaveModel?> getExistingWave({
    required String fromUserId,
    required String toUserId,
    required String venueId,
  });

  /// Sends a wave from one user to another at a venue.
  ///
  /// Validates:
  /// - Sender is not blocked by recipient.
  /// - No existing non-expired wave between these users at this venue.
  ///
  /// Creates a wave document with status 'sent' and a 2-hour TTL.
  /// Returns the created [WaveModel].
  ///
  /// Throws `AppException.permission` if sender is blocked.
  /// Throws `AppException.validation` if a wave already exists.
  Future<WaveModel> sendWave({
    required String fromUserId,
    required String toUserId,
    required String venueId,
    required String fromUserName,
    required String toUserName,
    required String venueName,
    String? fromUserPhotoUrl,
    String? toUserPhotoUrl,
  });

  /// Soft-deletes a wave by setting deletedAt and status to 'dismissed'.
  ///
  /// Uses `FieldValue.serverTimestamp()` for deletedAt.
  Future<void> dismissWave(String waveId);

  /// Returns `true` if [userId] is blocked by [targetUserId].
  ///
  /// Checks the `users/{targetUserId}/blockedUsers` subcollection for a
  /// document with id == [userId].
  Future<bool> isBlockedBy({
    required String userId,
    required String targetUserId,
  });
}
