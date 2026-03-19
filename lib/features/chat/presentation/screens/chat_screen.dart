import 'package:flutter/material.dart';

/// Chat screen — messages for a confirmed Collab.
class ChatScreen extends StatelessWidget {
  const ChatScreen({required this.collabId, super.key});

  final String collabId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Chat')),
      body: Center(
        key: const ValueKey('chat_screen'),
        child: Text(
          'Chat\n/collabs/$collabId/chat',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
