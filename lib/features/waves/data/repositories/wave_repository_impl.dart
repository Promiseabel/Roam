import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/firebase_constants.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/waves/data/models/wave_model.dart';
import 'package:roam/features/waves/data/repositories/wave_repository.dart';
import 'package:rxdart/rxdart.dart';

/// Firestore-backed implementation of [WaveRepository].
///
/// Manages wave creation, querying, and dismissal with soft-delete semantics.
/// Waves have a 2-hour TTL for non-mutual waves. Mutual detection is handled
/// by the `onWaveMutualDetection` Cloud Function.
@LazySingleton(as: WaveRepository)
class WaveRepositoryImpl implements WaveRepository {
  WaveRepositoryImpl(this._firebaseService);

  final FirebaseService _firebaseService;

  static const String _tag = 'WaveRepository';

  /// Wave time-to-live: 2 hours from creation.
  static const Duration _waveTtl = Duration(hours: 2);

  CollectionReference<Map<String, dynamic>> get _wavesRef =>
      _firebaseService.firestore.collection(
        FirebaseConstants.wavesCollection,
      );

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _firebaseService.firestore.collection(
        FirebaseConstants.usersCollection,
      );

  // ---------------------------------------------------------------------------
  // Public API
  // ---------------------------------------------------------------------------

  @override
  Stream<List<WaveModel>> getReceivedWavesStream(String userId) {
    return _wavesRef
        .where('toUserId', isEqualTo: userId)
        .where('deletedAt', isNull: true)
        .orderBy('createdAt', descending: true)
        .limit(100)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(WaveModelFirestore.fromFirestore)
              .where((wave) => !wave.isExpired)
              .toList(),
        );
  }

  @override
  Stream<List<WaveModel>> getSentWavesStream(String userId) {
    return _wavesRef
        .where('fromUserId', isEqualTo: userId)
        .where('deletedAt', isNull: true)
        .orderBy('createdAt', descending: true)
        .limit(100)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(WaveModelFirestore.fromFirestore)
              .where((wave) => !wave.isExpired)
              .toList(),
        );
  }

  @override
  Stream<List<WaveModel>> getMutualWavesStream(String userId) {
    // Firestore cannot OR across different fields in a single query.
    // Run two queries and merge with rxdart, deduplicating by wave id.
    final fromStream = _wavesRef
        .where('fromUserId', isEqualTo: userId)
        .where('status', isEqualTo: 'mutual')
        .where('deletedAt', isNull: true)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(WaveModelFirestore.fromFirestore)
              .toList(),
        );

    final toStream = _wavesRef
        .where('toUserId', isEqualTo: userId)
        .where('status', isEqualTo: 'mutual')
        .where('deletedAt', isNull: true)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(WaveModelFirestore.fromFirestore)
              .toList(),
        );

    return Rx.combineLatest2<List<WaveModel>, List<WaveModel>,
        List<WaveModel>>(
      fromStream,
      toStream,
      (fromWaves, toWaves) {
        // Deduplicate by wave id and sort by createdAt descending.
        final waveMap = <String, WaveModel>{};
        for (final wave in fromWaves) {
          waveMap[wave.id] = wave;
        }
        for (final wave in toWaves) {
          waveMap[wave.id] = wave;
        }
        final merged = waveMap.values.toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
        return merged;
      },
    );
  }

  @override
  Future<WaveModel?> getExistingWave({
    required String fromUserId,
    required String toUserId,
    required String venueId,
  }) async {
    try {
      // Check A -> B direction.
      final forwardSnapshot = await _wavesRef
          .where('fromUserId', isEqualTo: fromUserId)
          .where('toUserId', isEqualTo: toUserId)
          .where('venueId', isEqualTo: venueId)
          .where('deletedAt', isNull: true)
          .limit(1)
          .get();

      if (forwardSnapshot.docs.isNotEmpty) {
        final wave =
            WaveModelFirestore.fromFirestore(forwardSnapshot.docs.first);
        if (!wave.isExpired) return wave;
      }

      // Check B -> A direction.
      final reverseSnapshot = await _wavesRef
          .where('fromUserId', isEqualTo: toUserId)
          .where('toUserId', isEqualTo: fromUserId)
          .where('venueId', isEqualTo: venueId)
          .where('deletedAt', isNull: true)
          .limit(1)
          .get();

      if (reverseSnapshot.docs.isNotEmpty) {
        final wave =
            WaveModelFirestore.fromFirestore(reverseSnapshot.docs.first);
        if (!wave.isExpired) return wave;
      }

      return null;
    } on Exception catch (e) {
      AppLogger.error(
        'getExistingWave failed: $e',
        tag: _tag,
        error: e,
      );
      throw AppException.server(
        message: 'Failed to check for existing wave: $e',
      );
    }
  }

  @override
  Future<WaveModel> sendWave({
    required String fromUserId,
    required String toUserId,
    required String venueId,
    required String fromUserName,
    required String toUserName,
    required String venueName,
    String? fromUserPhotoUrl,
    String? toUserPhotoUrl,
  }) async {
    try {
      // 1. Check if sender is blocked by recipient.
      final blocked = await isBlockedBy(
        userId: fromUserId,
        targetUserId: toUserId,
      );
      if (blocked) {
        AppLogger.warning(
          'User $fromUserId is blocked by $toUserId — wave rejected',
          tag: _tag,
        );
        throw const AppException.permission(
          message: 'Unable to send wave to this user.',
        );
      }

      // 2. Check for existing non-expired wave between these users at venue.
      final existingWave = await getExistingWave(
        fromUserId: fromUserId,
        toUserId: toUserId,
        venueId: venueId,
      );
      if (existingWave != null) {
        AppLogger.warning(
          'Wave already exists between $fromUserId and $toUserId at $venueId',
          tag: _tag,
        );
        throw const AppException.validation(
          message: 'You already have an active wave with this person.',
        );
      }

      // 3. Create the wave document.
      // Note: createdAt uses DateTime.now() as a local placeholder only —
      // toCreateMap() overwrites it with FieldValue.serverTimestamp().
      // expiresAt must be computed locally since it's written as a
      // Timestamp.fromDate() in toCreateMap().
      final newDocRef = _wavesRef.doc();
      final now = DateTime.now();
      final expiresAt = now.add(_waveTtl);

      final newWave = WaveModel(
        id: newDocRef.id,
        fromUserId: fromUserId,
        toUserId: toUserId,
        venueId: venueId,
        status: 'sent',
        fromUserName: fromUserName,
        toUserName: toUserName,
        venueName: venueName,
        fromUserPhotoUrl: fromUserPhotoUrl,
        toUserPhotoUrl: toUserPhotoUrl,
        createdAt: now,
        expiresAt: expiresAt,
      );

      await newDocRef.set(newWave.toCreateMap());

      AppLogger.info(
        'Wave sent from $fromUserName to $toUserName at $venueName '
        '(id: ${newDocRef.id})',
        tag: _tag,
      );

      return newWave;
    } on AppException {
      rethrow;
    } on Exception catch (e) {
      AppLogger.error('sendWave failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to send wave: $e');
    }
  }

  @override
  Future<void> dismissWave(String waveId) async {
    try {
      await _wavesRef.doc(waveId).update({
        'status': 'dismissed',
        'deletedAt': FieldValue.serverTimestamp(),
        'deletedBy': _firebaseService.auth.currentUser?.uid,
      });

      AppLogger.info('Dismissed wave $waveId', tag: _tag);
    } on Exception catch (e) {
      AppLogger.error('dismissWave failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to dismiss wave: $e');
    }
  }

  @override
  Future<bool> isBlockedBy({
    required String userId,
    required String targetUserId,
  }) async {
    try {
      final blockedDoc = await _usersRef
          .doc(targetUserId)
          .collection(FirebaseConstants.blockedUsersSubcollection)
          .doc(userId)
          .get();

      return blockedDoc.exists;
    } on Exception catch (e) {
      AppLogger.error(
        'isBlockedBy check failed for $userId by $targetUserId: $e',
        tag: _tag,
        error: e,
      );
      // Fail open — if we cannot verify block status, allow the action
      // but log the error. This avoids blocking legitimate waves due to
      // transient Firestore errors.
      return false;
    }
  }
}
