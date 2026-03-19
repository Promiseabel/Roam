import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Skeleton loading state for the Profile screen.
///
/// Displays bone placeholders for banner, avatar, name,
/// vibe chips, and settings tiles.
class ProfileSkeleton extends StatelessWidget {
  const ProfileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Banner + overlapping avatar
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.bottomCenter,
              children: [
                Skeleton.leaf(
                  child: Container(
                    height: 160,
                    color: ColorTokens.inkSurface,
                  ),
                ),
                Positioned(
                  bottom: -32,
                  child: Skeleton.leaf(
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(
                        color: ColorTokens.ink3,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Gap(40), // 32 (overlap offset) + 8
            // Name bone
            Skeleton.leaf(
              child: Container(
                height: 24,
                width: 120,
                decoration: BoxDecoration(
                  color: ColorTokens.inkSurface,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const Gap(12),
            // Vibe chip bones
            Wrap(
              spacing: 8,
              children: List.generate(
                4,
                (_) => Skeleton.leaf(
                  child: Container(
                    height: 32,
                    width: 72,
                    decoration: BoxDecoration(
                      color: ColorTokens.inkSurface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ),
            const Gap(16),
            // Settings tile bones
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: List.generate(
                  3,
                  (_) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Skeleton.leaf(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: ColorTokens.inkSurface,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
