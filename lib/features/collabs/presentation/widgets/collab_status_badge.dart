import 'package:flutter/material.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// A small pill-shaped badge that communicates a collab's current status.
///
/// Colors follow the section semantics:
/// - Now / Active → roamMint
/// - Planned / Confirmed → jade
/// - Pending → tangerine
/// - Inactive / Recent → silver
/// - Done / Declined → silver (muted)
class CollabStatusBadge extends StatelessWidget {
  const CollabStatusBadge({
    required this.label,
    required this.color,
    this.muted = false,
    super.key,
  });

  /// Creates a badge from a collab status string.
  factory CollabStatusBadge.fromStatus(String status) {
    return switch (status) {
      'active' => const CollabStatusBadge(
          label: 'Now',
          color: ColorTokens.roamMint,
        ),
      'confirmed' => const CollabStatusBadge(
          label: 'Planned',
          color: ColorTokens.jade,
        ),
      'pending' => const CollabStatusBadge(
          label: 'Pending',
          color: ColorTokens.tangerine,
        ),
      'inactive' => const CollabStatusBadge(
          label: 'Recent',
          color: ColorTokens.silver,
        ),
      'completed' => const CollabStatusBadge(
          label: 'Done',
          color: ColorTokens.silver,
          muted: true,
        ),
      'declined' => const CollabStatusBadge(
          label: 'Declined',
          color: ColorTokens.silver,
          muted: true,
        ),
      'cancelled' => const CollabStatusBadge(
          label: 'Cancelled',
          color: ColorTokens.silver,
          muted: true,
        ),
      _ => const CollabStatusBadge(
          label: 'Unknown',
          color: ColorTokens.silver,
          muted: true,
        ),
    };
  }

  final String label;
  final Color color;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: muted ? 0.05 : 0.1),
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
