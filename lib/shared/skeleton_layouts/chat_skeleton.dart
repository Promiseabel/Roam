import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Skeleton loading state for the Chat screen.
///
/// Displays alternating left-aligned and right-aligned
/// message bubbles to simulate a chat conversation loading.
class ChatSkeleton extends StatelessWidget {
  const ChatSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final maxBubbleWidth = screenWidth * 0.6;

    return Skeletonizer(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Message 1 — left (other user)
            _buildBubble(
              alignment: Alignment.centerLeft,
              width: maxBubbleWidth * 0.8,
              height: 48,
              color: ColorTokens.inkSurface,
            ),
            const Gap(8),
            // Message 2 — right (current user)
            _buildBubble(
              alignment: Alignment.centerRight,
              width: maxBubbleWidth * 0.7,
              height: 40,
              color: ColorTokens.tangerine.withValues(alpha: 0.1),
            ),
            const Gap(8),
            // Message 3 — left
            _buildBubble(
              alignment: Alignment.centerLeft,
              width: maxBubbleWidth,
              height: 80,
              color: ColorTokens.inkSurface,
            ),
            const Gap(8),
            // Message 4 — right
            _buildBubble(
              alignment: Alignment.centerRight,
              width: maxBubbleWidth * 0.5,
              height: 40,
              color: ColorTokens.tangerine.withValues(alpha: 0.1),
            ),
            const Gap(8),
            // Message 5 — left
            _buildBubble(
              alignment: Alignment.centerLeft,
              width: maxBubbleWidth * 0.6,
              height: 56,
              color: ColorTokens.inkSurface,
            ),
            const Gap(8),
            // Message 6 — right
            _buildBubble(
              alignment: Alignment.centerRight,
              width: maxBubbleWidth * 0.9,
              height: 64,
              color: ColorTokens.tangerine.withValues(alpha: 0.1),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBubble({
    required Alignment alignment,
    required double width,
    required double height,
    required Color color,
  }) {
    return Align(
      alignment: alignment,
      child: Skeleton.leaf(
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
