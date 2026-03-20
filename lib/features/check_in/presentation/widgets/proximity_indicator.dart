import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// Shows the user's distance to a venue with color-coded proximity state.
///
/// - **Within proximity**: Jade icon + text
/// - **Too far**: Silver icon + text
/// - **Shake animation** when [triggerShake] is true (user tried to check in
///   from too far away).
class ProximityIndicator extends StatelessWidget {
  const ProximityIndicator({
    required this.distanceMeters,
    required this.isWithinProximity,
    this.triggerShake = false,
    super.key,
  });

  final double distanceMeters;
  final bool isWithinProximity;
  final bool triggerShake;

  String get _formattedDistance {
    if (distanceMeters < 1000) {
      return '${distanceMeters.toStringAsFixed(0)}m away';
    }
    return '${(distanceMeters / 1000).toStringAsFixed(1)}km away';
  }

  @override
  Widget build(BuildContext context) {
    final color = isWithinProximity ? ColorTokens.jade : ColorTokens.silver;

    Widget indicator = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          isWithinProximity ? LucideIcons.mapPin : LucideIcons.mapPinOff,
          size: 14,
          color: color,
        ),
        const Gap(4),
        Text(
          isWithinProximity ? 'Within range' : _formattedDistance,
          style: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: color,
          ),
        ),
      ],
    );

    if (triggerShake) {
      indicator = indicator
          .animate(onPlay: (controller) => controller.forward())
          .shakeX(
            hz: 3,
            amount: 6,
            duration: 400.ms,
          );
    }

    return indicator;
  }
}
