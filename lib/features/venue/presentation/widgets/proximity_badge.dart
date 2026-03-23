import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Badge showing check-in status or distance from venue.
///
/// When checked in: Jade background with "Checked in" text.
/// When not checked in: Silver text showing distance string.
class ProximityBadge extends StatelessWidget {
  const ProximityBadge({
    required this.isCheckedIn,
    this.distanceText,
    super.key,
  });

  final bool isCheckedIn;
  final String? distanceText;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: isCheckedIn ? 'Checked in' : (distanceText ?? 'Distance unknown'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isCheckedIn ? ColorTokens.jade : ColorTokens.ink3,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(
          isCheckedIn ? 'Checked in' : (distanceText ?? ''),
          style: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isCheckedIn ? ColorTokens.cloudWhite : ColorTokens.silver,
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 300.ms)
        .scale(begin: const Offset(0.8, 0.8), duration: 300.ms);
  }
}
