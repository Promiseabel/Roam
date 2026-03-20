import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// Floating action button to create a new event on the Discover screen.
class CreateEventFab extends StatelessWidget {
  const CreateEventFab({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Create a new event',
      child: FloatingActionButton(
        key: const ValueKey('create_event_fab'),
        backgroundColor: ColorTokens.hotPink,
        onPressed: () async {
          await HapticFeedback.lightImpact();
          AppLogger.info('Create event FAB tapped', tag: 'DiscoverScreen');
        },
        child: const Icon(
          LucideIcons.calendar,
          color: ColorTokens.cloudWhite,
        ),
      ),
    ).animate().fadeIn(delay: 200.ms).scale(
          begin: const Offset(0.8, 0.8),
          duration: 300.ms,
          curve: Curves.easeOut,
        );
  }
}
