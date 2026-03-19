import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Skeleton loading state for the Collabs List screen.
///
/// Displays three sections (Active, Pending, Past) with
/// bone placeholders for collab cards.
class CollabsListSkeleton extends StatelessWidget {
  const CollabsListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Active section
          _buildSection(),
          const Gap(24),
          // Pending section
          _buildSection(),
          const Gap(24),
          // Past section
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
        // Collab card bones
        ...List.generate(
          2,
          (_) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Skeleton.leaf(
              child: Container(
                height: 88,
                decoration: BoxDecoration(
                  color: ColorTokens.inkSurface,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
