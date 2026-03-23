import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Banner shown when a spontaneous collab is winding down.
///
/// Appears at the top of the chat with an amber/tangerine tint
/// and a "Plan something" CTA button.
class WindDownBanner extends StatelessWidget {
  const WindDownBanner({
    required this.onPlanTap,
    super.key,
  });

  final VoidCallback onPlanTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ColorTokens.tangerine.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(
            LucideIcons.clock,
            size: 18,
            color: ColorTokens.tangerine,
          ),
          const Gap(8),
          const Expanded(
            child: Text(
              'Connection winding down',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: ColorTokens.tangerine,
              ),
            ),
          ),
          const Gap(8),
          GestureDetector(
            onTap: onPlanTap,
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(color: ColorTokens.roamMint),
                borderRadius: BorderRadius.circular(100),
              ),
              child: const Text(
                'Plan something',
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: ColorTokens.roamMint,
                ),
              ),
            ),
          ),
        ],
      ),
    )
        .animate()
        .slideY(begin: -1, duration: 300.ms, curve: Curves.easeOut)
        .fadeIn(duration: 300.ms);
  }
}
