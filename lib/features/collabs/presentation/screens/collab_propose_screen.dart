import 'package:flutter/material.dart';

/// Propose a Collab — where, when, note fields.
class CollabProposeScreen extends StatelessWidget {
  const CollabProposeScreen({required this.waveId, super.key});

  final String waveId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Propose Collab')),
      body: Center(
        key: const ValueKey('collab_propose_screen'),
        child: Text(
          'Propose Collab\n/collabs/propose/$waveId',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
