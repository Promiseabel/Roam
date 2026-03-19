import 'package:flutter/material.dart';

/// Vibe selection — pick initial vibes during onboarding.
class VibeSelectionScreen extends StatelessWidget {
  const VibeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Select Vibes')),
      body: Center(
        key: const ValueKey('vibe_selection_screen'),
        child: Text(
          'Vibe Selection\n/onboarding/vibes',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
