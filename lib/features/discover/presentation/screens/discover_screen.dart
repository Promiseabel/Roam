import 'package:flutter/material.dart';

/// Discover tab — Map view with venue/event pins, search, FAB.
class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Discover')),
      body: Center(
        key: const ValueKey('discover_screen'),
        child: Text(
          'Discover Map\n/discover',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
