import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/firebase_constants.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/services/location_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/check_in/data/models/check_in_model.dart';
import 'package:roam/features/check_in/data/repositories/check_in_repository.dart';

/// Firestore-backed implementation of [CheckInRepository].
///
/// Enforces one active check-in per user via transactions.
/// Validates proximity before allowing check-in.
/// Maintains venue activeCheckInCount and user activeCheckInId atomically.
@LazySingleton(as: CheckInRepository)
class CheckInRepositoryImpl implements CheckInRepository {
  CheckInRepositoryImpl(this._firebaseService, this._locationService);

  final FirebaseService _firebaseService;
  final LocationService _locationService;

  static const String _tag = 'CheckInRepository';

  /// Default check-in duration: 24 hours.
  static const Duration _checkInDuration = Duration(hours: 24);

  /// Proximity radius in meters for check-in eligibility.
  static const double _proximityRadiusMeters = 100;

  /// Buffer zone in meters added to proximity boundary.
  static const double _proximityBufferMeters = 10;

  /// Maximum acceptable GPS accuracy in meters.
  static const double _maxGpsAccuracyMeters = 65;

  CollectionReference<Map<String, dynamic>> get _checkInsRef =>
      _firebaseService.firestore.collection(
        FirebaseConstants.checkInsCollection,
      );

  CollectionReference<Map<String, dynamic>> get _venuesRef =>
      _firebaseService.firestore.collection(
        FirebaseConstants.venuesCollection,
      );

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _firebaseService.firestore.collection(
        FirebaseConstants.usersCollection,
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
  Future<bool> isWithinProximity(double venueLat, double venueLng) async {
    final position = await _locationService.getCurrentPosition();

    if (position.accuracy > _maxGpsAccuracyMeters) {
      AppLogger.warning(
        'GPS accuracy too low: ${position.accuracy}m (max: ${_maxGpsAccuracyMeters}m)',
        tag: _tag,
      );
      throw AppException.location(
        message:
            'GPS accuracy is too low (${position.accuracy.toStringAsFixed(0)}m). '
            'Move to an open area and try again.',
      );
    }

    final distance = _locationService.getDistanceBetween(
      startLat: position.latitude,
      startLng: position.longitude,
      endLat: venueLat,
      endLng: venueLng,
    );

    final withinRange =
        distance <= (_proximityRadiusMeters + _proximityBufferMeters);

    AppLogger.debug(
      'Proximity check: ${distance.toStringAsFixed(1)}m from venue '
      '(limit: ${_proximityRadiusMeters + _proximityBufferMeters}m) '
      '-> ${withinRange ? "within range" : "out of range"}',
      tag: _tag,
    );

    return withinRange;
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
      // Note: checkedInAt uses DateTime.now() as a local placeholder —
      // toCreateMap() overwrites it with FieldValue.serverTimestamp().
      // expiresAt must be computed locally since toCreateMap() writes it
      // as Timestamp.fromDate().
      final now = DateTime.now();
      final expiresAt = now.add(_checkInDuration);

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
        checkedInAt: now,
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

      final venueDocRef = _venuesRef.doc(venueId);
      final userDocRef = _usersRef.doc(userId);

      await _firebaseService.firestore.runTransaction((transaction) async {
        // 1. If there's an existing active check-in at a different venue,
        //    soft-delete it and decrement the old venue's count.
        for (final doc in activeSnapshot.docs) {
          final freshDoc = await transaction.get(doc.reference);
          if (freshDoc.exists &&
              freshDoc.data()?['status'] == 'active') {
            transaction.update(doc.reference, {
              'status': 'checkedOut',
              'checkedOutAt': FieldValue.serverTimestamp(),
            });

            // Decrement old venue's activeCheckInCount.
            final oldVenueId = freshDoc.data()?['venueId'] as String?;
            if (oldVenueId != null && oldVenueId != venueId) {
              final oldVenueRef = _venuesRef.doc(oldVenueId);
              transaction.update(oldVenueRef, {
                'activeCheckInCount': FieldValue.increment(-1),
              });
            }
          }
        }

        // 2. Create the new check-in + update counts atomically.
        transaction
          ..set(newDocRef, newCheckIn.toCreateMap())
          ..update(venueDocRef, {
            'activeCheckInCount': FieldValue.increment(1),
          })
          ..update(userDocRef, {
            'activeCheckInId': newDocRef.id,
          });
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
      final checkInDoc = await _checkInsRef.doc(checkInId).get();
      if (!checkInDoc.exists) {
        throw const AppException.notFound(
          message: 'Check-in not found.',
        );
      }

      final data = checkInDoc.data()!;
      final venueId = data['venueId'] as String;
      final userId = data['userId'] as String;

      final checkInRef = _checkInsRef.doc(checkInId);
      final venueDocRef = _venuesRef.doc(venueId);
      final userDocRef = _usersRef.doc(userId);

      await _firebaseService.firestore.runTransaction((transaction) async {
        // Re-read inside transaction to ensure consistency.
        final freshDoc = await transaction.get(checkInRef);
        if (!freshDoc.exists ||
            freshDoc.data()?['status'] != 'active') {
          return;
        }

        // Mark checked out + update counts atomically.
        transaction
          ..update(checkInRef, {
            'status': 'checkedOut',
            'checkedOutAt': FieldValue.serverTimestamp(),
          })
          ..update(venueDocRef, {
            'activeCheckInCount': FieldValue.increment(-1),
          })
          ..update(userDocRef, {
            'activeCheckInId': null,
          });
      });

      AppLogger.info('Checked out check-in $checkInId', tag: _tag);
    } on AppException {
      rethrow;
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
