import 'package:flutter/material.dart';

/// Waves tab — incoming (mutual + received) and sent waves.
class WavesListScreen extends StatelessWidget {
  const WavesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Waves')),
      body: Center(
        key: const ValueKey('waves_list_screen'),
        child: Text(
          'Waves List\n/waves',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
