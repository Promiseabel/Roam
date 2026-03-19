import 'package:flutter/material.dart';

/// Edit profile — name, photo, banner.
class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: Center(
        key: const ValueKey('edit_profile_screen'),
        child: Text(
          'Edit Profile\n/profile/edit',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
