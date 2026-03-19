import 'package:flutter/material.dart';

/// Name and photo setup — first name, profile photo.
class NamePhotoScreen extends StatelessWidget {
  const NamePhotoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile Setup')),
      body: Center(
        key: const ValueKey('name_photo_screen'),
        child: Text(
          'Name & Photo\n/onboarding/profile',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
