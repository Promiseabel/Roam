import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Skeleton loading state for the Waves List screen.
///
/// Displays two sections (Mutual/Received and Sent) with
/// bone placeholders for wave cards.
class WavesListSkeleton extends StatelessWidget {
  const WavesListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Section 1
          _buildSection(),
          const Gap(24),
          // Section 2
          _buildSection(),
        ],
      ),
    );
  }

  Widget _buildSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header bone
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
        const Gap(8),
        // Wave card bones
        ...List.generate(
          3,
          (_) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Skeleton.leaf(
              child: Container(
                height: 72,
                decoration: BoxDecoration(
                  color: ColorTokens.inkSurface,
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: ColorTokens.ink3,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const Gap(12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 14,
                            width: 100,
                            decoration: BoxDecoration(
                              color: ColorTokens.ink3,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const Gap(4),
                          Container(
                            height: 12,
                            width: 60,
                            decoration: BoxDecoration(
                              color: ColorTokens.ink3,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
