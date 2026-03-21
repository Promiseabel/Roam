import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/collabs/data/models/collab_model.dart';

part 'chat_session.freezed.dart';
part 'chat_session.g.dart';

/// Represents a chat session derived from a Collab, containing
/// the partner's info and collab metadata needed for the chat UI.
@freezed
abstract class ChatSession with _$ChatSession {
  const factory ChatSession({
    required String collabId,
    required String partnerName,
    required String collabStatus,
    required String collabWhere,
    required String collabWhen,
    String? partnerPhotoUrl,
    String? collabOrigin,
    DateTime? expiresAt,
  }) = _ChatSession;

  factory ChatSession.fromJson(Map<String, dynamic> json) =>
      _$ChatSessionFromJson(json);
}

/// Factory helpers for [ChatSession].
extension ChatSessionFactory on ChatSession {
  /// Creates a [ChatSession] from a [CollabModel] and the current user's ID.
  ///
  /// Determines which user is the "partner" (the other user) and extracts
  /// their name and photo.
  static ChatSession fromCollab(CollabModel collab, String currentUserId) {
    final isProposer = collab.proposerId == currentUserId;
    return ChatSession(
      collabId: collab.id,
      partnerName: isProposer ? collab.recipientName : collab.proposerName,
      partnerPhotoUrl:
          isProposer ? collab.recipientPhotoUrl : collab.proposerPhotoUrl,
      collabStatus: collab.status,
      collabOrigin: collab.origin,
      collabWhere: collab.where,
      collabWhen: collab.when,
      expiresAt: collab.expiresAt,
    );
  }
}
