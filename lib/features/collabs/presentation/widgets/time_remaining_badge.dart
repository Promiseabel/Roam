import 'dart:async';

import 'package:flutter/material.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Shows a countdown like "1h 23m left" for spontaneous collabs.
///
/// Color changes based on urgency:
/// - > 30min → roamMint
/// - < 30min → tangerine
/// - < 10min → hotPink
class TimeRemainingBadge extends StatefulWidget {
  const TimeRemainingBadge({required this.expiresAt, super.key});

  final DateTime expiresAt;

  @override
  State<TimeRemainingBadge> createState() => _TimeRemainingBadgeState();
}

class _TimeRemainingBadgeState extends State<TimeRemainingBadge> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final remaining = widget.expiresAt.difference(DateTime.now());
    if (remaining.isNegative) {
      return const SizedBox.shrink();
    }

    final minutes = remaining.inMinutes;
    final label = minutes >= 60
        ? '${remaining.inHours}h ${minutes % 60}m left'
        : '${minutes}m left';

    final color = minutes < 10
        ? ColorTokens.hotPink
        : minutes < 30
            ? ColorTokens.tangerine
            : ColorTokens.roamMint;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}
