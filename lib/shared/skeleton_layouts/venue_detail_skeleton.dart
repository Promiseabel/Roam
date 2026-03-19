import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Skeleton loading state for the Venue Detail screen.
///
/// Displays bone placeholders for the hero image, venue name,
/// vibe chips, and user rows.
class VenueDetailSkeleton extends StatelessWidget {
  const VenueDetailSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero area
            Skeleton.leaf(
              child: Container(
                height: 200,
                color: ColorTokens.inkSurface,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(16),
                  // Venue name bone
                  Skeleton.leaf(
                    child: Container(
                      height: 24,
                      width: 200,
                      decoration: BoxDecoration(
                        color: ColorTokens.inkSurface,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const Gap(8),
                  // Area / status bone
                  Skeleton.leaf(
                    child: Container(
                      height: 16,
                      width: 150,
                      decoration: BoxDecoration(
                        color: ColorTokens.inkSurface,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const Gap(16),
                  // Vibe chip bones
                  Wrap(
                    spacing: 8,
                    children: List.generate(
                      3,
                      (_) => Skeleton.leaf(
                        child: Container(
                          height: 36,
                          width: 80,
                          decoration: BoxDecoration(
                            color: ColorTokens.inkSurface,
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Gap(16),
                  // User row bones
                  ...List.generate(
                    4,
                    (_) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          // Avatar circle
                          Skeleton.leaf(
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(
                                color: ColorTokens.inkSurface,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          const Gap(12),
                          // Text bones
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Skeleton.leaf(
                                child: Container(
                                  height: 14,
                                  width: 120,
                                  decoration: BoxDecoration(
                                    color: ColorTokens.inkSurface,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                              const Gap(4),
                              Skeleton.leaf(
                                child: Container(
                                  height: 12,
                                  width: 80,
                                  decoration: BoxDecoration(
                                    color: ColorTokens.inkSurface,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
