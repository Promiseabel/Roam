import 'package:flutter/material.dart';

/// Blocked users list — manage blocked users.
class BlockedUsersScreen extends StatelessWidget {
  const BlockedUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Blocked Users')),
      body: Center(
        key: const ValueKey('blocked_users_screen'),
        child: Text(
          'Blocked Users\n/profile/blocked',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
