import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// A hero image for venue detail, designed for use inside a SliverAppBar
/// flexibleSpace. Shows a parallax CachedNetworkImage with placeholder/error
/// fallbacks.
class VenueHeroImage extends StatelessWidget {
  const VenueHeroImage({
    this.photoUrl,
    super.key,
  });

  final String? photoUrl;

  @override
  Widget build(BuildContext context) {
    final hasImage = photoUrl != null && photoUrl!.isNotEmpty;

    if (!hasImage) {
      return _placeholder();
    }

    return CachedNetworkImage(
      imageUrl: photoUrl!,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      placeholder: (_, __) => _placeholder(),
      errorWidget: (_, __, ___) => _placeholder(),
    );
  }

  Widget _placeholder() {
    return const ColoredBox(
      color: ColorTokens.inkSurface,
      child: Center(
        child: Icon(
          LucideIcons.mapPin,
          size: 48,
          color: ColorTokens.silver,
        ),
      ),
    );
  }
}
