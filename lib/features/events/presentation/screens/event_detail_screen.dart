import 'package:flutter/material.dart';

/// Event detail — event info, attendees, check-in.
class EventDetailScreen extends StatelessWidget {
  const EventDetailScreen({required this.eventId, super.key});

  final String eventId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Event Detail')),
      body: Center(
        key: const ValueKey('event_detail_screen'),
        child: Text(
          'Event Detail\n/discover/event/$eventId',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
