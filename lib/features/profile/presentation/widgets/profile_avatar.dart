import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/user_avatar.dart';

/// Profile avatar with a 3px white border and optional edit badge.
///
/// The edit badge is a small coral circle with a camera icon,
/// positioned at the bottom-right corner with a 44dp hit area.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    this.imageUrl,
    this.radius = 32,
    this.showEditBadge = true,
    this.onEditTap,
    super.key,
  });

  final String? imageUrl;
  final double radius;
  final bool showEditBadge;
  final VoidCallback? onEditTap;

  @override
  Widget build(BuildContext context) {
    final avatar = Semantics(
      label: 'Profile photo',
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: ColorTokens.ink.withValues(alpha: 0.6),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: UserAvatar(
          imageUrl: imageUrl,
          radius: radius,
          borderColor: ColorTokens.cloudWhite,
          borderWidth: 3,
        ),
      ),
    );

    if (!showEditBadge) return avatar;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        avatar,
        Positioned(
          right: -2,
          bottom: -2,
          child: GestureDetector(
            onTap: onEditTap,
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 48,
              height: 48,
              child: Align(
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: ColorTokens.tangerine,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.camera,
                    size: 16,
                    color: ColorTokens.cloudWhite,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
