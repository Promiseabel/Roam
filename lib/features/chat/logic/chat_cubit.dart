import 'dart:async' show StreamSubscription, Timer, unawaited;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/chat/data/models/chat_session.dart';
import 'package:roam/features/chat/data/models/message_model.dart';
import 'package:roam/features/chat/data/repositories/chat_repository.dart';
import 'package:roam/features/chat/logic/chat_state.dart';
import 'package:roam/features/collabs/data/repositories/collab_repository.dart';

/// Manages chat messages and session state for a single Collab conversation.
///
/// Subscribes to real-time Firestore messages stream and monitors
/// spontaneous collab wind-down timing.
@injectable
class ChatCubit extends Cubit<ChatState> {
  ChatCubit(this._chatRepository, this._collabRepository)
      : super(const ChatState.initial());

  final ChatRepository _chatRepository;
  final CollabRepository _collabRepository;
  static const String _tag = 'ChatCubit';

  StreamSubscription<List<MessageModel>>? _messagesSubscription;
  Timer? _windDownTimer;
  ChatSession? _chatSession;

  /// Start the chat for a given collab and current user.
  Future<void> start({
    required String collabId,
    required String currentUserId,
  }) async {
    emit(const ChatState.loading());

    try {
      // 1. Fetch collab to build ChatSession
      final collab = await _collabRepository.getCollabById(collabId);
      _chatSession = ChatSessionFactory.fromCollab(collab, currentUserId);

      final isReadOnly =
          collab.status == 'inactive' || collab.status == 'completed';

      // 2. Start wind-down timer for spontaneous collabs
      if (_chatSession!.collabOrigin == 'spontaneous' &&
          _chatSession!.expiresAt != null &&
          !isReadOnly) {
        _startWindDownTimer();
      }

      // 3. Subscribe to messages stream
      unawaited(_messagesSubscription?.cancel());
      _messagesSubscription =
          _chatRepository.getMessages(collabId).listen(
        (messages) {
          emit(ChatState.loaded(
            messages: messages,
            chatSession: _chatSession!,
            isReadOnly: isReadOnly,
            isWindingDown: _checkWindingDown(_chatSession!),
            isSending: false,
            hasMore: messages.length >= 50,
          ),);
        },
        onError: (Object error) {
          AppLogger.error(
            'Messages stream error: $error',
            tag: _tag,
            error: error,
          );
          final message = error is AppException
              ? error.userFriendlyMessage
              : 'Failed to load messages.';
          emit(ChatState.error(message));
        },
      );
    } on AppException catch (e) {
      emit(ChatState.error(e.userFriendlyMessage));
    } on Exception catch (e) {
      AppLogger.error('Chat start failed: $e', tag: _tag, error: e);
      emit(const ChatState.error('Failed to load chat.'));
    }
  }

  /// Send a text message. Uses optimistic UI.
  Future<void> sendMessage({
    required String text,
    required String senderId,
    required String senderName,
    String? senderPhotoUrl,
  }) async {
    final currentState = state;
    if (currentState is! ChatLoaded || currentState.isReadOnly) return;

    // Optimistic: mark as sending
    emit(currentState.copyWith(isSending: true));

    try {
      await _chatRepository.sendMessage(
        collabId: currentState.chatSession.collabId,
        text: text,
        senderId: senderId,
        senderName: senderName,
        senderPhotoUrl: senderPhotoUrl,
      );
      // Stream will deliver the new message; just clear sending flag
      final updatedState = state;
      if (updatedState is ChatLoaded) {
        emit(updatedState.copyWith(isSending: false));
      }
    } on Exception catch (e) {
      AppLogger.error('sendMessage failed: $e', tag: _tag, error: e);
      // Revert sending flag
      final updatedState = state;
      if (updatedState is ChatLoaded) {
        emit(updatedState.copyWith(isSending: false));
      }
    }
  }

  /// Mark a message as read.
  Future<void> markAsRead(String messageId) async {
    try {
      await _chatRepository.markAsRead(messageId);
    } on Exception catch (e) {
      AppLogger.error('markAsRead failed: $e', tag: _tag, error: e);
    }
  }

  /// Check if a spontaneous collab is within 10 minutes of expiry.
  bool _checkWindingDown(ChatSession session) {
    if (session.collabOrigin != 'spontaneous' || session.expiresAt == null) {
      return false;
    }
    final timeUntilExpiry = session.expiresAt!.difference(DateTime.now());
    return timeUntilExpiry.inMinutes <= 10 && !timeUntilExpiry.isNegative;
  }

  /// Start a periodic timer to check wind-down status.
  void _startWindDownTimer() {
    _windDownTimer?.cancel();
    _windDownTimer = Timer.periodic(
      const Duration(minutes: 1),
      (_) {
        final currentState = state;
        if (currentState is ChatLoaded && _chatSession != null) {
          final isWindingDown = _checkWindingDown(_chatSession!);
          if (isWindingDown != currentState.isWindingDown) {
            emit(currentState.copyWith(isWindingDown: isWindingDown));
          }
        }
      },
    );
  }

  @override
  Future<void> close() async {
    await _messagesSubscription?.cancel();
    _windDownTimer?.cancel();
    return super.close();
  }
}
