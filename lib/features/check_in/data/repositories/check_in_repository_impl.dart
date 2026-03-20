import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/firebase_constants.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/check_in/data/models/check_in_model.dart';
import 'package:roam/features/check_in/data/repositories/check_in_repository.dart';

/// Firestore-backed implementation of [CheckInRepository].
///
/// Enforces one active check-in per user via transactions.
@LazySingleton(as: CheckInRepository)
class CheckInRepositoryImpl implements CheckInRepository {
  CheckInRepositoryImpl(this._firebaseService);

  final FirebaseService _firebaseService;

  static const String _tag = 'CheckInRepository';

  /// Default check-in duration: 24 hours.
  static const Duration _checkInDuration = Duration(hours: 24);

  CollectionReference<Map<String, dynamic>> get _checkInsRef =>
      _firebaseService.firestore.collection(
        FirebaseConstants.checkInsCollection,
      );

  // ---------------------------------------------------------------------------
  // Public API
  // ---------------------------------------------------------------------------

  @override
  Stream<List<CheckInModel>> getActiveCheckInsStream(String venueId) {
    return _checkInsRef
        .where('venueId', isEqualTo: venueId)
        .where('status', isEqualTo: 'active')
        .where('deletedAt', isNull: true)
        .orderBy('checkedInAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(CheckInModelFirestore.fromFirestore)
              .toList(),
        );
  }

  @override
  Future<CheckInModel?> getUserActiveCheckIn(String userId) async {
    try {
      final snapshot = await _checkInsRef
          .where('userId', isEqualTo: userId)
          .where('status', isEqualTo: 'active')
          .where('deletedAt', isNull: true)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) return null;
      return CheckInModelFirestore.fromFirestore(snapshot.docs.first);
    } on Exception catch (e) {
      AppLogger.error(
        'getUserActiveCheckIn failed for $userId: $e',
        tag: _tag,
        error: e,
      );
      throw AppException.server(
        message: 'Failed to fetch active check-in: $e',
      );
    }
  }

  @override
  Future<CheckInModel> checkIn({
    required String userId,
    required String venueId,
    required String vibe,
    required String venueName,
    required String userName,
    String? userPhotoUrl,
    String? eventId,
  }) async {
    try {
      final newDocRef = _checkInsRef.doc();
      final expiresAt = DateTime.now().add(_checkInDuration);

      final newCheckIn = CheckInModel(
        id: newDocRef.id,
        userId: userId,
        venueId: venueId,
        eventId: eventId,
        vibe: vibe,
        status: 'active',
        venueName: venueName,
        userName: userName,
        userPhotoUrl: userPhotoUrl,
        checkedInAt: DateTime.now(),
        expiresAt: expiresAt,
      );

      // Query for existing active check-in outside the transaction
      // (Firestore transactions only support get-by-reference, not queries).
      final activeSnapshot = await _checkInsRef
          .where('userId', isEqualTo: userId)
          .where('status', isEqualTo: 'active')
          .where('deletedAt', isNull: true)
          .limit(1)
          .get();

      await _firebaseService.firestore.runTransaction((transaction) async {
        // 1. Soft-delete any existing active check-in.
        for (final doc in activeSnapshot.docs) {
          final freshDoc = await transaction.get(doc.reference);
          if (freshDoc.exists &&
              freshDoc.data()?['status'] == 'active') {
            transaction.update(doc.reference, {
              'status': 'checkedOut',
              'checkedOutAt': FieldValue.serverTimestamp(),
            });
          }
        }

        // 2. Create the new check-in.
        transaction.set(newDocRef, newCheckIn.toCreateMap());
      });

      AppLogger.info(
        'User $userId checked in at $venueName ($venueId)',
        tag: _tag,
      );

      return newCheckIn;
    } on AppException {
      rethrow;
    } on Exception catch (e) {
      AppLogger.error('checkIn failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to check in: $e');
    }
  }

  @override
  Future<void> checkOut(String checkInId) async {
    try {
      await _checkInsRef.doc(checkInId).update({
        'status': 'checkedOut',
        'checkedOutAt': FieldValue.serverTimestamp(),
      });

      AppLogger.info('Checked out check-in $checkInId', tag: _tag);
    } on Exception catch (e) {
      AppLogger.error('checkOut failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to check out: $e');
    }
  }

  @override
  Future<void> updateVibe(String checkInId, String vibe) async {
    try {
      await _checkInsRef.doc(checkInId).update({'vibe': vibe});

      AppLogger.debug('Updated vibe to $vibe for $checkInId', tag: _tag);
    } on Exception catch (e) {
      AppLogger.error('updateVibe failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to update vibe: $e');
    }
  }
}
