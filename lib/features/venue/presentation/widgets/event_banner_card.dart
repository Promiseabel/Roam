import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/brand_gradient_button.dart';

/// A card banner showing an active event at a venue.
///
/// Displays event name (Hot Pink), creator, time left, joined count,
/// and a "Join this event" CTA.
class EventBannerCard extends StatelessWidget {
  const EventBannerCard({
    required this.eventName,
    this.creatorName,
    this.timeLeft,
    this.joinedCount = 0,
    this.onJoinTap,
    super.key,
  });

  final String eventName;
  final String? creatorName;
  final String? timeLeft;
  final int joinedCount;
  final VoidCallback? onJoinTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Event: $eventName',
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ColorTokens.inkSurface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              eventName,
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: ColorTokens.hotPink,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (creatorName != null) ...[
              const Gap(4),
              Text(
                'by $creatorName',
                style: const TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: ColorTokens.silver,
                ),
              ),
            ],
            const Gap(12),
            Row(
              children: [
                const Icon(
                  LucideIcons.users,
                  size: 14,
                  color: ColorTokens.silver,
                ),
                const Gap(4),
                Text(
                  '$joinedCount joined',
                  style: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: ColorTokens.silver,
                  ),
                ),
                if (timeLeft != null) ...[
                  const Gap(16),
                  const Icon(
                    LucideIcons.clock,
                    size: 14,
                    color: ColorTokens.silver,
                  ),
                  const Gap(4),
                  Text(
                    timeLeft!,
                    style: const TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: ColorTokens.silver,
                    ),
                  ),
                ],
              ],
            ),
            const Gap(12),
            SizedBox(
              width: double.infinity,
              child: BrandGradientButton(
                label: 'Join this event',
                onTap: onJoinTap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
