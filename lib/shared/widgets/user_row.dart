import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/user_avatar.dart';

/// A standard row displaying a user's avatar, name, and optional subtitle.
///
/// Minimum height of 56dp for comfortable touch targets.
class UserRow extends StatelessWidget {
  const UserRow({
    required this.name,
    this.subtitle,
    this.photoUrl,
    this.trailing,
    this.onTap,
    super.key,
  });

  final String name;
  final String? subtitle;
  final String? photoUrl;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: name,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            child: Row(
              children: [
                UserAvatar(imageUrl: photoUrl),
                const Gap(12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: ColorTokens.cloudWhite,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitle != null) ...[
                        const Gap(2),
                        Text(
                          subtitle!,
                          style: const TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: ColorTokens.silver,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                if (trailing != null) ...[
                  const Gap(8),
                  trailing!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
