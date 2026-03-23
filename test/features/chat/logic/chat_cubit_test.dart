import 'dart:async' show unawaited;

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:roam/features/chat/data/models/message_model.dart';
import 'package:roam/features/chat/logic/chat_cubit.dart';
import 'package:roam/features/chat/logic/chat_state.dart';

import '../../../fixtures/model_factories.dart';
import '../../../helpers/mocks.dart';

void main() {
  late MockChatRepository mockChatRepo;
  late MockCollabRepository mockCollabRepo;

  setUp(() {
    mockChatRepo = MockChatRepository();
    mockCollabRepo = MockCollabRepository();
  });

  ChatCubit buildCubit() => ChatCubit(mockChatRepo, mockCollabRepo);

  group('ChatCubit', () {
    test('initial state is ChatState.initial()', () {
      final cubit = buildCubit();
      expect(cubit.state, const ChatState.initial());
      unawaited(cubit.close());
    });

    blocTest<ChatCubit, ChatState>(
      'start() emits loading then loaded with messages from stream',
      build: () {
        when(() => mockCollabRepo.getCollabById(any<String>()))
            .thenAnswer((_) async => TestFixtures.collab(
                  status: 'confirmed',
                ),);
        final msg1 = TestFixtures.message(text: 'Hello');
        final msg2 = TestFixtures.message(id: 'msg-2', text: 'Hi there');
        when(() => mockChatRepo.getMessages(any<String>()))
            .thenAnswer((_) => Stream.value([msg1, msg2]));
        return buildCubit();
      },
      act: (cubit) => cubit.start(
        collabId: 'collab-1',
        currentUserId: 'user-1',
      ),
      expect: () => [
        const ChatState.loading(),
        isA<ChatLoaded>()
            .having((s) => s.messages.length, 'messages.length', 2)
            .having((s) => s.chatSession.partnerName, 'partnerName', 'Bob')
            .having((s) => s.isReadOnly, 'isReadOnly', false)
            .having((s) => s.isSending, 'isSending', false),
      ],
    );

    blocTest<ChatCubit, ChatState>(
      'start() with inactive collab sets isReadOnly = true',
      build: () {
        when(() => mockCollabRepo.getCollabById(any<String>()))
            .thenAnswer((_) async => TestFixtures.collab(
                  status: 'inactive',
                ),);
        when(() => mockChatRepo.getMessages(any<String>()))
            .thenAnswer(
          (_) => Stream.value(<MessageModel>[]),
        );
        return buildCubit();
      },
      act: (cubit) => cubit.start(
        collabId: 'collab-1',
        currentUserId: 'user-1',
      ),
      expect: () => [
        const ChatState.loading(),
        isA<ChatLoaded>()
            .having((s) => s.isReadOnly, 'isReadOnly', true),
      ],
    );

    blocTest<ChatCubit, ChatState>(
      'start() with confirmed collab sets isReadOnly = false',
      build: () {
        when(() => mockCollabRepo.getCollabById(any<String>()))
            .thenAnswer((_) async => TestFixtures.collab(
                  status: 'confirmed',
                  proposerId: 'user-2',
                  proposerName: 'Bob',
                  recipientName: 'Alice',
                ),);
        when(() => mockChatRepo.getMessages(any<String>()))
            .thenAnswer(
          (_) => Stream.value(<MessageModel>[]),
        );
        return buildCubit();
      },
      act: (cubit) => cubit.start(
        collabId: 'collab-1',
        currentUserId: 'user-1',
      ),
      expect: () => [
        const ChatState.loading(),
        isA<ChatLoaded>()
            .having((s) => s.isReadOnly, 'isReadOnly', false)
            .having((s) => s.chatSession.partnerName, 'partnerName', 'Bob'),
      ],
    );

    blocTest<ChatCubit, ChatState>(
      'start() with completed collab sets isReadOnly = true',
      build: () {
        when(() => mockCollabRepo.getCollabById(any<String>()))
            .thenAnswer((_) async => TestFixtures.collab(
                  status: 'completed',
                ),);
        when(() => mockChatRepo.getMessages(any<String>()))
            .thenAnswer(
          (_) => Stream.value(<MessageModel>[]),
        );
        return buildCubit();
      },
      act: (cubit) => cubit.start(
        collabId: 'collab-1',
        currentUserId: 'user-1',
      ),
      expect: () => [
        const ChatState.loading(),
        isA<ChatLoaded>()
            .having((s) => s.isReadOnly, 'isReadOnly', true),
      ],
    );

    blocTest<ChatCubit, ChatState>(
      'sendMessage emits with isSending = true then clears it',
      build: () {
        when(() => mockChatRepo.sendMessage(
              collabId: any(named: 'collabId'),
              text: any(named: 'text'),
              senderId: any(named: 'senderId'),
              senderName: any(named: 'senderName'),
              senderPhotoUrl: any(named: 'senderPhotoUrl'),
            ),).thenAnswer((_) async => TestFixtures.message(
              id: 'msg-new',
              text: 'Hey!',
            ),);
        return buildCubit();
      },
      seed: () => ChatState.loaded(
        messages: [TestFixtures.message()],
        chatSession: TestFixtures.chatSession(),
        isReadOnly: false,
        isWindingDown: false,
        isSending: false,
        hasMore: false,
      ),
      act: (cubit) => cubit.sendMessage(
        text: 'Hey!',
        senderId: 'user-1',
        senderName: 'Alice',
      ),
      expect: () => [
        isA<ChatLoaded>().having((s) => s.isSending, 'isSending', true),
        isA<ChatLoaded>().having((s) => s.isSending, 'isSending', false),
      ],
      verify: (_) {
        verify(() => mockChatRepo.sendMessage(
              collabId: any(named: 'collabId'),
              text: any(named: 'text'),
              senderId: any(named: 'senderId'),
              senderName: any(named: 'senderName'),
              senderPhotoUrl: any(named: 'senderPhotoUrl'),
            ),).called(1);
      },
    );

    blocTest<ChatCubit, ChatState>(
      'sendMessage when isReadOnly does nothing',
      build: () {
        when(() => mockCollabRepo.getCollabById(any<String>()))
            .thenAnswer((_) async => TestFixtures.collab(
                  status: 'inactive',
                ),);
        when(() => mockChatRepo.getMessages(any<String>()))
            .thenAnswer(
          (_) => Stream.value(<MessageModel>[]),
        );
        return buildCubit();
      },
      act: (cubit) async {
        await cubit.start(collabId: 'collab-1', currentUserId: 'user-1');
        await cubit.sendMessage(
          text: 'Should not send',
          senderId: 'user-1',
          senderName: 'Alice',
        );
      },
      expect: () => [
        const ChatState.loading(),
        isA<ChatLoaded>().having((s) => s.isReadOnly, 'isReadOnly', true),
      ],
      verify: (_) {
        verifyNever(() => mockChatRepo.sendMessage(
              collabId: any(named: 'collabId'),
              text: any(named: 'text'),
              senderId: any(named: 'senderId'),
              senderName: any(named: 'senderName'),
              senderPhotoUrl: any(named: 'senderPhotoUrl'),
            ),);
      },
    );

    blocTest<ChatCubit, ChatState>(
      'start() with error from getCollabById emits error state',
      build: () {
        when(() => mockCollabRepo.getCollabById(any<String>()))
            .thenThrow(Exception('Network error'));
        return buildCubit();
      },
      act: (cubit) => cubit.start(
        collabId: 'collab-1',
        currentUserId: 'user-1',
      ),
      expect: () => [
        const ChatState.loading(),
        const ChatState.error('Failed to load chat.'),
      ],
    );

    blocTest<ChatCubit, ChatState>(
      'start() with stream error emits error state',
      build: () {
        when(() => mockCollabRepo.getCollabById(any<String>()))
            .thenAnswer((_) async => TestFixtures.collab(
                  status: 'confirmed',
                ),);
        when(() => mockChatRepo.getMessages(any<String>()))
            .thenAnswer(
          (_) => Stream<List<MessageModel>>.error(
            Exception('Stream failed'),
          ),
        );
        return buildCubit();
      },
      act: (cubit) => cubit.start(
        collabId: 'collab-1',
        currentUserId: 'user-1',
      ),
      expect: () => [
        const ChatState.loading(),
        const ChatState.error('Failed to load messages.'),
      ],
    );

    blocTest<ChatCubit, ChatState>(
      'markAsRead calls chatRepository.markAsRead',
      build: () {
        when(() => mockChatRepo.markAsRead(any<String>()))
            .thenAnswer((_) async {});
        return buildCubit();
      },
      act: (cubit) => cubit.markAsRead('msg-1'),
      expect: () => <ChatState>[],
      verify: (_) {
        verify(() => mockChatRepo.markAsRead('msg-1')).called(1);
      },
    );

    blocTest<ChatCubit, ChatState>(
      'start() determines partner from currentUserId (recipient perspective)',
      build: () {
        when(() => mockCollabRepo.getCollabById(any<String>()))
            .thenAnswer((_) async => TestFixtures.collab(
                  status: 'confirmed',
                ),);
        when(() => mockChatRepo.getMessages(any<String>()))
            .thenAnswer(
          (_) => Stream.value(<MessageModel>[]),
        );
        return buildCubit();
      },
      act: (cubit) => cubit.start(
        collabId: 'collab-1',
        currentUserId: 'user-2',
      ),
      expect: () => [
        const ChatState.loading(),
        isA<ChatLoaded>()
            .having(
              (s) => s.chatSession.partnerName,
              'partnerName',
              'Alice',
            ),
      ],
    );
  });
}
