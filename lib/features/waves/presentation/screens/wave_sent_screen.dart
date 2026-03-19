import 'package:flutter/material.dart';

/// Wave sent confirmation screen.
class WaveSentScreen extends StatelessWidget {
  const WaveSentScreen({required this.waveId, super.key});

  final String waveId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Wave Sent')),
      body: Center(
        key: const ValueKey('wave_sent_screen'),
        child: Text(
          'Wave Sent\n/waves/sent/$waveId',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
