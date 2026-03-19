import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// A circular avatar that displays a user's profile image.
///
/// Falls back to a Lucide user icon when [imageUrl] is null,
/// and shows an alert icon on load error.
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    this.imageUrl,
    this.radius = 20,
    this.borderColor,
    this.borderWidth = 0,
    super.key,
  });

  final String? imageUrl;
  final double radius;
  final Color? borderColor;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null && imageUrl!.isNotEmpty;

    Widget avatar;
    if (hasImage) {
      avatar = CachedNetworkImage(
        imageUrl: imageUrl!,
        imageBuilder: (context, imageProvider) => CircleAvatar(
          radius: radius,
          backgroundImage: imageProvider,
          backgroundColor: ColorTokens.inkSurface,
        ),
        placeholder: (context, url) => CircleAvatar(
          radius: radius,
          backgroundColor: ColorTokens.inkSurface,
          child: Icon(
            LucideIcons.user,
            size: radius,
            color: ColorTokens.silver,
          ),
        ),
        errorWidget: (context, url, error) => CircleAvatar(
          radius: radius,
          backgroundColor: ColorTokens.inkSurface,
          child: Icon(
            LucideIcons.alertCircle,
            size: radius,
            color: ColorTokens.silver,
          ),
        ),
      );
    } else {
      avatar = CircleAvatar(
        radius: radius,
        backgroundColor: ColorTokens.inkSurface,
        child: Icon(
          LucideIcons.user,
          size: radius,
          color: ColorTokens.silver,
        ),
      );
    }

    if (borderColor != null && borderWidth > 0) {
      return DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: borderColor!, width: borderWidth),
        ),
        child: Padding(
          padding: EdgeInsets.all(borderWidth),
          child: avatar,
        ),
      );
    }

    return avatar;
  }
}
