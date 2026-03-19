import 'package:flutter/material.dart';

/// Mutual wave celebration — unlocks Collab CTA.
class MutualWaveScreen extends StatelessWidget {
  const MutualWaveScreen({required this.waveId, super.key});

  final String waveId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Mutual Wave')),
      body: Center(
        key: const ValueKey('mutual_wave_screen'),
        child: Text(
          'Mutual Wave\n/waves/mutual/$waveId',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
