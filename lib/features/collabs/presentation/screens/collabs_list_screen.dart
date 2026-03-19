import 'package:flutter/material.dart';

/// Collabs tab — active, pending, and past collabs.
class CollabsListScreen extends StatelessWidget {
  const CollabsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Collabs')),
      body: Center(
        key: const ValueKey('collabs_list_screen'),
        child: Text(
          'Collabs List\n/collabs',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
