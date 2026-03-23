import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/firebase_constants.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/auth_service.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/privacy/data/models/blocked_user_model.dart';
import 'package:roam/features/privacy/data/repositories/block_repository.dart';

/// Firestore-backed implementation of [BlockRepository].
@LazySingleton(as: BlockRepository)
class BlockRepositoryImpl implements BlockRepository {
  BlockRepositoryImpl(this._firebaseService, this._authService);

  final FirebaseService _firebaseService;
  final AuthService _authService;

  static const String _tag = 'BlockRepository';

  String get _currentUid {
    final uid = _authService.currentUser?.uid;
    if (uid == null) {
      throw const AppException.auth(message: 'Not signed in.');
    }
    return uid;
  }

  CollectionReference<Map<String, dynamic>> get _blockedUsersRef =>
      _firebaseService.firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(_currentUid)
          .collection(FirebaseConstants.blockedUsersSubcollection);

  CollectionReference<Map<String, dynamic>> get _reportsRef =>
      _firebaseService.firestore.collection(
        FirebaseConstants.reportsCollection,
      );

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _firebaseService.firestore.collection(
        FirebaseConstants.usersCollection,
      );

  @override
  Future<void> blockUser({
    required String blockedUserId,
    String? blockedUserName,
    String? blockedUserPhotoUrl,
  }) async {
    try {
      // If name not provided, fetch from users collection
      var name = blockedUserName;
      var photoUrl = blockedUserPhotoUrl;
      if (name == null) {
        final userDoc = await _usersRef.doc(blockedUserId).get();
        if (userDoc.exists) {
          final data = userDoc.data()!;
          name = data['firstName'] as String?;
          photoUrl ??= data['photoUrl'] as String?;
        }
      }

      await _blockedUsersRef.doc(blockedUserId).set({
        'blockedUserName': name,
        'blockedUserPhotoUrl': photoUrl,
        'blockedAt': FieldValue.serverTimestamp(),
      });

      AppLogger.info(
        'Blocked user $blockedUserId',
        tag: _tag,
      );
    } on FirebaseException catch (e) {
      AppLogger.error('blockUser failed: $e', tag: _tag, error: e);
      throw AppException.server(message: e.message);
    }
  }

  @override
  Future<void> unblockUser(String blockedUserId) async {
    try {
      await _blockedUsersRef.doc(blockedUserId).delete();

      AppLogger.info(
        'Unblocked user $blockedUserId',
        tag: _tag,
      );
    } on FirebaseException catch (e) {
      AppLogger.error('unblockUser failed: $e', tag: _tag, error: e);
      throw AppException.server(message: e.message);
    }
  }

  @override
  Stream<List<BlockedUserModel>> getBlockedUsers() {
    return _blockedUsersRef
        .orderBy('blockedAt', descending: true)
        .limit(200)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(BlockedUserModelFirestore.fromFirestore)
              .toList(),
        );
  }

  @override
  Future<void> reportUser({
    required String reportedUserId,
    required String category,
    String? description,
    String? reportedUserName,
    String? reportedUserPhotoUrl,
  }) async {
    try {
      // Create report document
      await _reportsRef.add({
        'reporterId': _currentUid,
        'reportedUserId': reportedUserId,
        'category': category,
        'description': description,
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      AppLogger.info(
        'Report submitted for user $reportedUserId, category: $category',
        tag: _tag,
      );

      // Auto-block after reporting
      await blockUser(
        blockedUserId: reportedUserId,
        blockedUserName: reportedUserName,
        blockedUserPhotoUrl: reportedUserPhotoUrl,
      );
    } on FirebaseException catch (e) {
      AppLogger.error('reportUser failed: $e', tag: _tag, error: e);
      throw AppException.server(message: e.message);
    }
  }
}
