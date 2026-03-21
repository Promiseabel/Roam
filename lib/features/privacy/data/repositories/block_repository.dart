import 'package:roam/features/privacy/data/models/blocked_user_model.dart';

/// Abstract interface for block and report operations.
///
/// Manages blocking/unblocking users and submitting reports.
/// Blocked users are stored in users/{uid}/blockedUsers subcollection.
/// Reports are stored in the top-level reports collection.
abstract class BlockRepository {
  /// Blocks a user. Creates a document in users/{currentUid}/blockedUsers/{blockedUserId}.
  ///
  /// Also fetches the blocked user's name and photo for display.
  Future<void> blockUser({
    required String blockedUserId,
    String? blockedUserName,
    String? blockedUserPhotoUrl,
  });

  /// Unblocks a user. Deletes the document from the blockedUsers subcollection.
  Future<void> unblockUser(String blockedUserId);

  /// Returns a real-time stream of blocked users, ordered by blockedAt descending.
  Stream<List<BlockedUserModel>> getBlockedUsers();

  /// Submits a report against a user and auto-blocks them.
  ///
  /// Creates a report document in the reports collection, then calls [blockUser].
  Future<void> reportUser({
    required String reportedUserId,
    required String category,
    String? description,
    String? reportedUserName,
    String? reportedUserPhotoUrl,
  });
}
