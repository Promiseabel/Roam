import 'package:flutter/material.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Skeleton loading state for the Discover screen.
///
/// Displays a fake search bar and map placeholder while
/// the real map data is loading.
class DiscoverSkeleton extends StatelessWidget {
  const DiscoverSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: Column(
        children: [
          // Fake search bar
          Skeleton.leaf(
            child: Container(
              height: 48,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: ColorTokens.inkSurface,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          // Map placeholder
          Expanded(
            child: Skeleton.leaf(
              child: Container(
                color: ColorTokens.inkSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
