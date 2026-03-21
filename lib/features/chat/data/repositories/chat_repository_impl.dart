import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/firebase_constants.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/chat/data/models/message_model.dart';
import 'package:roam/features/chat/data/repositories/chat_repository.dart';

/// Firestore-backed implementation of [ChatRepository].
@LazySingleton(as: ChatRepository)
class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl(this._firebaseService);

  final FirebaseService _firebaseService;
  static const String _tag = 'ChatRepository';

  CollectionReference<Map<String, dynamic>> get _messagesRef =>
      _firebaseService.firestore
          .collection(FirebaseConstants.messagesCollection);

  @override
  Stream<List<MessageModel>> getMessages(String collabId) {
    return _messagesRef
        .where('collabId', isEqualTo: collabId)
        .where('deletedAt', isNull: true)
        .orderBy('sentAt', descending: true)
        .limit(50)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(MessageModelFirestore.fromFirestore)
              .toList(),
        );
  }

  @override
  Future<MessageModel> sendMessage({
    required String collabId,
    required String text,
    required String senderId,
    required String senderName,
    String? senderPhotoUrl,
  }) async {
    try {
      final newDocRef = _messagesRef.doc();
      final messageId = newDocRef.id;

      final message = MessageModel(
        id: messageId,
        collabId: collabId,
        senderId: senderId,
        text: text,
        type: 'text',
        senderName: senderName,
        senderPhotoUrl: senderPhotoUrl,
        sentAt: DateTime.now(), // Placeholder; server timestamp used in write
      );

      await newDocRef.set(message.toCreateMap());

      AppLogger.info(
        'Message sent: $messageId in collab $collabId',
        tag: _tag,
      );

      return message;
    } on AppException {
      rethrow;
    } on Exception catch (e) {
      AppLogger.error('sendMessage failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to send message: $e');
    }
  }

  @override
  Future<void> markAsRead(String messageId) async {
    try {
      await _messagesRef.doc(messageId).update({
        'readAt': FieldValue.serverTimestamp(),
      });
    } on Exception catch (e) {
      AppLogger.error('markAsRead failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to mark message as read: $e');
    }
  }

  @override
  Stream<int> getUnreadCount(String collabId, String userId) {
    return _messagesRef
        .where('collabId', isEqualTo: collabId)
        .where('senderId', isNotEqualTo: userId)
        .where('readAt', isNull: true)
        .where('deletedAt', isNull: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }
}
