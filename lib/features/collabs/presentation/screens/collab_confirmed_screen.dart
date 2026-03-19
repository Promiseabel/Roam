import 'package:flutter/material.dart';

/// Confirmed Collab detail — where, when, countdown.
class CollabConfirmedScreen extends StatelessWidget {
  const CollabConfirmedScreen({required this.collabId, super.key});

  final String collabId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Collab Confirmed')),
      body: Center(
        key: const ValueKey('collab_confirmed_screen'),
        child: Text(
          'Collab Confirmed\n/collabs/confirmed/$collabId',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
