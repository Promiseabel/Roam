import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/firebase_constants.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/collabs/data/models/collab_model.dart';
import 'package:roam/features/collabs/data/models/collab_proposal.dart';
import 'package:roam/features/collabs/data/repositories/collab_repository.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';

/// Firestore-backed implementation of [CollabRepository].
@LazySingleton(as: CollabRepository)
class CollabRepositoryImpl implements CollabRepository {
  CollabRepositoryImpl(this._firebaseService);

  final FirebaseService _firebaseService;
  static const String _tag = 'CollabRepository';

  CollectionReference<Map<String, dynamic>> get _collabsRef =>
      _firebaseService.firestore
          .collection(FirebaseConstants.collabsCollection);

  CollectionReference<Map<String, dynamic>> get _wavesRef =>
      _firebaseService.firestore
          .collection(FirebaseConstants.wavesCollection);

  CollectionReference<Map<String, dynamic>> get _notificationsRef =>
      _firebaseService.firestore
          .collection(FirebaseConstants.notificationsCollection);

  @override
  Future<CollabModel> proposeCollab({
    required CollabProposal proposal,
    required UserModel currentUser,
  }) async {
    try {
      // 1. Verify mutual wave exists between users
      final mutualWaveQuery = await _wavesRef
          .where('fromUserId', isEqualTo: currentUser.uid)
          .where('toUserId', isEqualTo: proposal.toUserId)
          .where('status', isEqualTo: 'mutual')
          .where('deletedAt', isNull: true)
          .limit(1)
          .get();

      if (mutualWaveQuery.docs.isEmpty) {
        throw const AppException.validation(
          message: 'A mutual wave is required to propose a Collab.',
        );
      }

      // 2. Check no existing non-Done collab between this pair
      final existingCollab = await getActiveCollabBetween(
        currentUser.uid,
        proposal.toUserId,
      );
      if (existingCollab != null) {
        throw const AppException.validation(
          message: 'You already have an active Collab with this person.',
        );
      }

      // 3. Look up recipient info from the wave
      final recipientQuery = await _firebaseService.firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(proposal.toUserId)
          .get();
      final recipientData = recipientQuery.data();
      final recipientName =
          recipientData?['firstName'] as String? ?? 'Someone';
      final recipientPhotoUrl = recipientData?['photoUrl'] as String?;

      // 4. Create collab document with userIds sorted alphabetically
      final sortedUserIds = [currentUser.uid, proposal.toUserId]..sort();
      final newDocRef = _collabsRef.doc();
      final collabId = newDocRef.id;

      // Note: createdAt/updatedAt use DateTime.now() as local placeholders —
      // toCreateMap() overwrites them with FieldValue.serverTimestamp().
      final now = DateTime.now();
      final newCollab = CollabModel(
        id: collabId,
        userIds: sortedUserIds,
        proposerId: currentUser.uid,
        waveId: proposal.waveId,
        where: proposal.where,
        when: proposal.when,
        format: proposal.format,
        status: 'pending',
        parentCollabId: proposal.parentCollabId,
        proposerName: currentUser.firstName,
        proposerPhotoUrl: currentUser.photoUrl,
        recipientName: recipientName,
        recipientPhotoUrl: recipientPhotoUrl,
        chatId: collabId,
        note: proposal.note,
        createdAt: now,
        updatedAt: now,
      );

      await newDocRef.set(newCollab.toCreateMap());

      // 5. Create notification for recipient
      await _notificationsRef.add({
        'userId': proposal.toUserId,
        'type': 'collabRequest',
        'title': 'New Collab request!',
        'body': '${currentUser.firstName} wants to Collab with you',
        'payload': {'collabId': collabId},
        'imageUrl': currentUser.photoUrl,
        'readAt': null,
        'deletedAt': null,
        'createdAt': FieldValue.serverTimestamp(),
      });

      AppLogger.info(
        'Collab proposed: $collabId from ${currentUser.uid} to ${proposal.toUserId}',
        tag: _tag,
      );

      return newCollab;
    } on AppException {
      rethrow;
    } on Exception catch (e) {
      AppLogger.error('proposeCollab failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to propose Collab: $e');
    }
  }

  @override
  Future<void> confirmCollab(String collabId) async {
    try {
      await _collabsRef.doc(collabId).update({
        'status': 'confirmed',
        'confirmedAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Create notification for both users
      final collab = await getCollabById(collabId);
      for (final userId in collab.userIds) {
        await _notificationsRef.add({
          'userId': userId,
          'type': 'collabConfirmed',
          'title': 'Collab confirmed!',
          'body': 'Chat is now unlocked. See you there!',
          'payload': {'collabId': collabId},
          'readAt': null,
          'deletedAt': null,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      AppLogger.info('Collab confirmed: $collabId', tag: _tag);
    } on AppException {
      rethrow;
    } on Exception catch (e) {
      AppLogger.error('confirmCollab failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to confirm Collab: $e');
    }
  }

  @override
  Future<void> declineCollab(String collabId) async {
    try {
      await _collabsRef.doc(collabId).update({
        'status': 'declined',
        'updatedAt': FieldValue.serverTimestamp(),
      });

      AppLogger.info('Collab declined: $collabId', tag: _tag);
    } on Exception catch (e) {
      AppLogger.error('declineCollab failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to decline Collab: $e');
    }
  }

  @override
  Future<void> cancelCollab(String collabId) async {
    try {
      await _collabsRef.doc(collabId).update({
        'status': 'cancelled',
        'updatedAt': FieldValue.serverTimestamp(),
      });

      AppLogger.info('Collab cancelled: $collabId', tag: _tag);
    } on Exception catch (e) {
      AppLogger.error('cancelCollab failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to cancel Collab: $e');
    }
  }

  @override
  Stream<List<CollabModel>> getCollabsForUser(String userId) {
    return _collabsRef
        .where('userIds', arrayContains: userId)
        .where('deletedAt', isNull: true)
        .orderBy('updatedAt', descending: true)
        .limit(100)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map(CollabModelFirestore.fromFirestore)
            .toList(),);
  }

  @override
  Future<CollabModel> getCollabById(String collabId) async {
    try {
      final doc = await _collabsRef.doc(collabId).get();
      if (!doc.exists) {
        throw const AppException.notFound(
          message: 'Collab not found.',
        );
      }
      return CollabModelFirestore.fromFirestore(doc);
    } on AppException {
      rethrow;
    } on Exception catch (e) {
      AppLogger.error('getCollabById failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to load Collab: $e');
    }
  }

  @override
  Future<CollabModel?> getActiveCollabBetween(
    String userId1,
    String userId2,
  ) async {
    // userIds are sorted alphabetically in the document
    final sortedIds = [userId1, userId2]..sort();

    final query = await _collabsRef
        .where('userIds', isEqualTo: sortedIds)
        .where('deletedAt', isNull: true)
        .get();

    final activeCollabs = query.docs
        .map(CollabModelFirestore.fromFirestore)
        .where((c) => !c.isDone)
        .toList();

    return activeCollabs.isEmpty ? null : activeCollabs.first;
  }

  @override
  Future<void> transitionToInactive(String collabId) async {
    try {
      await _collabsRef.doc(collabId).update({
        'status': 'inactive',
        'inactiveAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      AppLogger.info('Collab transitioned to inactive: $collabId', tag: _tag);
    } on Exception catch (e) {
      AppLogger.error(
        'transitionToInactive failed: $e',
        tag: _tag,
        error: e,
      );
      throw AppException.server(
        message: 'Failed to deactivate Collab: $e',
      );
    }
  }

  @override
  Future<CollabModel?> getActiveCollabForWave(String waveId) async {
    try {
      final query = await _collabsRef
          .where('waveId', isEqualTo: waveId)
          .where('deletedAt', isNull: true)
          .get();

      final activeCollabs = query.docs
          .map(CollabModelFirestore.fromFirestore)
          .where((c) => !c.isDone && !c.isInactive)
          .toList();

      return activeCollabs.isEmpty ? null : activeCollabs.first;
    } on Exception catch (e) {
      AppLogger.error(
        'getActiveCollabForWave failed: $e',
        tag: _tag,
        error: e,
      );
      throw AppException.server(
        message: 'Failed to find Collab for wave: $e',
      );
    }
  }

  @override
  Future<CollabModel> createSpontaneousCollab({
    required String waveId,
    required List<String> userIds,
    required String user1Name,
    required String user2Name,
    required String venueName,
    String? user1PhotoUrl,
    String? user2PhotoUrl,
  }) async {
    try {
      final sortedUserIds = List<String>.from(userIds)..sort();
      final newDocRef = _collabsRef.doc();
      final collabId = newDocRef.id;
      // Note: createdAt/updatedAt use DateTime.now() as local placeholders —
      // toCreateMap() overwrites them with FieldValue.serverTimestamp().
      // expiresAt must be computed locally since toCreateMap() writes it
      // as Timestamp.fromDate().
      final now = DateTime.now();
      final expiresAt = now.add(const Duration(hours: 2));

      final newCollab = CollabModel(
        id: collabId,
        userIds: sortedUserIds,
        proposerId: sortedUserIds.first,
        waveId: waveId,
        where: venueName,
        when: 'Now',
        format: 'other',
        status: 'active',
        origin: 'spontaneous',
        proposerName: user1Name,
        proposerPhotoUrl: user1PhotoUrl,
        recipientName: user2Name,
        recipientPhotoUrl: user2PhotoUrl,
        chatId: collabId,
        expiresAt: expiresAt,
        createdAt: now,
        updatedAt: now,
      );

      await newDocRef.set(newCollab.toCreateMap());

      AppLogger.info(
        'Spontaneous collab created: $collabId between ${sortedUserIds.join(", ")}',
        tag: _tag,
      );

      return newCollab;
    } on AppException {
      rethrow;
    } on Exception catch (e) {
      AppLogger.error(
        'createSpontaneousCollab failed: $e',
        tag: _tag,
        error: e,
      );
      throw AppException.server(
        message: 'Failed to create spontaneous Collab: $e',
      );
    }
  }
}
