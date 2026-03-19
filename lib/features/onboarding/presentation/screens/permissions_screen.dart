import 'package:flutter/material.dart';

/// Permissions — request location and notification permissions.
class PermissionsScreen extends StatelessWidget {
  const PermissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Permissions')),
      body: Center(
        key: const ValueKey('permissions_screen'),
        child: Text(
          'Permissions\n/onboarding/permissions',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
