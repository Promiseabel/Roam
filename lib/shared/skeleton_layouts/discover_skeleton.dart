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
      child: Stack(
        children: [
          // Map placeholder (full screen)
          Positioned.fill(
            child: Skeleton.leaf(
              child: Container(color: ColorTokens.inkSurface),
            ),
          ),

          // Fake search bar (top, matching real layout)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Skeleton.leaf(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: ColorTokens.ink3,
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
