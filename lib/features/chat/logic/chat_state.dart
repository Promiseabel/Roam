import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/chat/data/models/chat_session.dart';
import 'package:roam/features/chat/data/models/message_model.dart';

part 'chat_state.freezed.dart';

/// State for the chat screen.
@freezed
sealed class ChatState with _$ChatState {
  const factory ChatState.initial() = ChatInitial;
  const factory ChatState.loading() = ChatLoading;
  const factory ChatState.loaded({
    required List<MessageModel> messages,
    required ChatSession chatSession,
    required bool isReadOnly,
    required bool isWindingDown,
    required bool isSending,
    required bool hasMore,
  }) = ChatLoaded;
  const factory ChatState.error(String message) = ChatError;
}
