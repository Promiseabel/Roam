import 'package:flutter/material.dart';

/// Notification settings — toggle push notification categories.
class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: Center(
        key: const ValueKey('notification_settings_screen'),
        child: Text(
          'Notification Settings\n/profile/notifications',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
