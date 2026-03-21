import 'package:roam/features/collabs/data/models/collab_model.dart';
import 'package:roam/features/collabs/data/models/collab_proposal.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';

/// Abstract interface for collab operations.
abstract class CollabRepository {
  /// Propose a new collab between two users with a mutual wave.
  ///
  /// Verifies mutual wave exists and no active collab between the pair.
  Future<CollabModel> proposeCollab({
    required CollabProposal proposal,
    required UserModel currentUser,
  });

  /// Confirm a pending collab (recipient accepts all fields).
  Future<void> confirmCollab(String collabId);

  /// Decline a pending collab ("I can't make it").
  Future<void> declineCollab(String collabId);

  /// Cancel a collab (proposer withdraws before confirmation).
  Future<void> cancelCollab(String collabId);

  /// Real-time stream of all collabs for a user.
  Stream<List<CollabModel>> getCollabsForUser(String userId);

  /// Fetch a single collab by ID.
  Future<CollabModel> getCollabById(String collabId);

  /// Check if an active (non-terminal) collab exists between two users.
  Future<CollabModel?> getActiveCollabBetween(String userId1, String userId2);

  /// Transition a collab to inactive status (e.g. spontaneous collab timed out).
  Future<void> transitionToInactive(String collabId);

  /// Get the active (non-terminal) collab associated with a specific wave.
  Future<CollabModel?> getActiveCollabForWave(String waveId);

  /// Create a spontaneous collab from a mutual wave.
  Future<CollabModel> createSpontaneousCollab({
    required String waveId,
    required List<String> userIds,
    required String user1Name,
    required String user2Name,
    required String venueName,
    String? user1PhotoUrl,
    String? user2PhotoUrl,
  });
}
