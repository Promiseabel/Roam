import 'package:flutter/material.dart';

/// Venue detail — people list, vibe picker, wave buttons.
class VenueDetailScreen extends StatelessWidget {
  const VenueDetailScreen({required this.venueId, super.key});

  final String venueId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Venue Detail')),
      body: Center(
        key: const ValueKey('venue_detail_screen'),
        child: Text(
          'Venue Detail\n/discover/venue/$venueId',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
