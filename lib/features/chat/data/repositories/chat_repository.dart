import 'package:roam/features/chat/data/models/message_model.dart';

/// Abstract interface for chat message operations.
abstract class ChatRepository {
  /// Real-time stream of messages for a collab, ordered by sentAt DESC.
  ///
  /// Excludes soft-deleted messages. Limited to most recent 50 messages.
  Stream<List<MessageModel>> getMessages(String collabId);

  /// Send a text message in a collab chat.
  ///
  /// Returns the created [MessageModel] with a placeholder sentAt
  /// (server timestamp resolves on Firestore).
  Future<MessageModel> sendMessage({
    required String collabId,
    required String text,
    required String senderId,
    required String senderName,
    String? senderPhotoUrl,
  });

  /// Mark a message as read by updating readAt with server timestamp.
  Future<void> markAsRead(String messageId);

  /// Real-time stream of unread message count for a collab.
  ///
  /// Counts messages where senderId != userId and readAt == null.
  Stream<int> getUnreadCount(String collabId, String userId);
}
