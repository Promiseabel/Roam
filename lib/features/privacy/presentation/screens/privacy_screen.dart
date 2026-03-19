import 'package:flutter/material.dart';

/// Privacy settings — wave filter, vibe filter.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Privacy')),
      body: Center(
        key: const ValueKey('privacy_screen'),
        child: Text(
          'Privacy Settings\n/profile/privacy',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
