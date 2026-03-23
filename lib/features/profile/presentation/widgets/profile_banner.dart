import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:roam/shared/theme/brand_gradient.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// Profile banner with CachedNetworkImage and gradient overlay.
///
/// Falls back to the brand gradient when [bannerUrl] is null or empty.
class ProfileBanner extends StatelessWidget {
  const ProfileBanner({
    required this.height,
    this.bannerUrl,
    super.key,
  });

  final double height;
  final String? bannerUrl;

  @override
  Widget build(BuildContext context) {
    final hasBanner = bannerUrl != null && bannerUrl!.isNotEmpty;

    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (hasBanner)
            CachedNetworkImage(
              imageUrl: bannerUrl!,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(
                decoration: const BoxDecoration(
                  gradient: BrandGradient.gradient,
                ),
              ),
              errorWidget: (_, __, ___) => Container(
                decoration: const BoxDecoration(
                  gradient: BrandGradient.gradient,
                ),
              ),
            )
          else
            Container(
              decoration: const BoxDecoration(
                gradient: BrandGradient.gradient,
              ),
            ),
          // Gradient overlay: transparent at top -> Ink at bottom.
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.transparent,
                  ColorTokens.ink,
                ],
                stops: [0.0, 0.65, 1.0],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
