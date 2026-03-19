import 'package:flutter/material.dart';

/// Incoming Collab — confirm or decline.
class CollabIncomingScreen extends StatelessWidget {
  const CollabIncomingScreen({required this.collabId, super.key});

  final String collabId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Incoming Collab')),
      body: Center(
        key: const ValueKey('collab_incoming_screen'),
        child: Text(
          'Incoming Collab\n/collabs/incoming/$collabId',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
