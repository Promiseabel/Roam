import 'package:flutter/material.dart';

/// Phone authentication — enter phone number, verify OTP.
class PhoneAuthScreen extends StatelessWidget {
  const PhoneAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Phone Verification')),
      body: Center(
        key: const ValueKey('phone_auth_screen'),
        child: Text(
          'Phone Auth\n/onboarding/phone',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
