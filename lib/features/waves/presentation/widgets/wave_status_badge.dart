import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:roam/features/waves/data/models/wave_model.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// A small pill-shaped badge that communicates the current status of a wave.
///
/// Displays different text and colors based on whether the wave is mutual,
/// received, or sent. Mutual waves get a subtle glow animation to draw
/// attention to the available Collab action.
class WaveStatusBadge extends StatelessWidget {
  const WaveStatusBadge({
    required this.wave,
    required this.isCurrentUserSender,
    super.key,
  });

  final WaveModel wave;
  final bool isCurrentUserSender;

  @override
  Widget build(BuildContext context) {
    final (label, color) = _resolveStatus();

    Widget badge = Container(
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

    // Mutual waves get a subtle glow to highlight the Collab opportunity.
    if (wave.isMutual) {
      badge = badge
          .animate(onPlay: (controller) => controller.repeat(reverse: true))
          .shimmer(
            duration: 2000.ms,
            color: ColorTokens.roamMint.withValues(alpha: 0.3),
          );
    }

    return badge;
  }

  /// Returns the label text and accent color for the current wave status.
  (String, Color) _resolveStatus() {
    if (wave.isMutual) {
      return ('Mutual \u00B7 Collab available', ColorTokens.roamMint);
    }
    if (!isCurrentUserSender) {
      return ('Waved at you', ColorTokens.roamCoral);
    }
    return ('Waiting for wave back', ColorTokens.silver);
  }
}
