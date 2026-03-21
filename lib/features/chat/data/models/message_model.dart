import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_model.freezed.dart';
part 'message_model.g.dart';

/// A chat message within a Collab conversation.
///
/// Schema matches SDD Section 3.7. Top-level `messages` collection,
/// partitioned by `collabId`.
@freezed
abstract class MessageModel with _$MessageModel {
  const factory MessageModel({
    required String id,
    required String collabId,
    required String senderId,
    required String text,
    required String type,
    required String senderName,
    required DateTime sentAt,
    String? imageUrl,
    String? senderPhotoUrl,
    DateTime? readAt,
    DateTime? deletedAt,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
}

/// Firestore serialization for [MessageModel].
extension MessageModelFirestore on MessageModel {
  /// Creates a [MessageModel] from a Firestore document snapshot.
  static MessageModel fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
    return MessageModel(
      id: doc.id,
      collabId: data['collabId'] as String? ?? '',
      senderId: data['senderId'] as String? ?? '',
      text: data['text'] as String? ?? '',
      type: data['type'] as String? ?? 'text',
      senderName: data['senderName'] as String? ?? '',
      senderPhotoUrl: data['senderPhotoUrl'] as String?,
      imageUrl: data['imageUrl'] as String?,
      sentAt: (data['sentAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      readAt: (data['readAt'] as Timestamp?)?.toDate(),
      deletedAt: (data['deletedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Converts to a Firestore-compatible map for document creation.
  ///
  /// Uses `FieldValue.serverTimestamp()` for sentAt.
  Map<String, dynamic> toCreateMap() {
    return {
      'collabId': collabId,
      'senderId': senderId,
      'text': text,
      'type': type,
      'senderName': senderName,
      'senderPhotoUrl': senderPhotoUrl,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'sentAt': FieldValue.serverTimestamp(),
      'readAt': null,
      'deletedAt': null,
    };
  }
}

/// Computed helpers for [MessageModel].
extension MessageModelHelpers on MessageModel {
  /// Whether this is a system-generated message.
  bool get isSystem => type.startsWith('system');

  /// Whether this is a user-sent text message.
  bool get isText => type == 'text';

  /// Whether this is an image message.
  bool get isImage => type == 'image';

  /// Whether this message has been read by the recipient.
  bool get isRead => readAt != null;

  /// Whether this message has been soft-deleted.
  bool get isDeleted => deletedAt != null;
}
