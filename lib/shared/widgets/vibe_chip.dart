import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/core/enums/vibe_type.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// A selectable chip representing a [VibeType].
///
/// Shows a Lucide icon prefix and label. Selected state shows tangerine
/// border with 10% tangerine fill; unselected shows silver 30% border.
class VibeChip extends StatelessWidget {
  const VibeChip({
    required this.vibe,
    required this.isSelected,
    this.onTap,
    super.key,
  });

  final VibeType vibe;
  final bool isSelected;
  final VoidCallback? onTap;

  IconData _iconForVibe(VibeType vibe) {
    return switch (vibe) {
      VibeType.chill => LucideIcons.coffee,
      VibeType.working => LucideIcons.laptop,
      VibeType.reading => LucideIcons.bookOpen,
      VibeType.listening => LucideIcons.headphones,
      VibeType.social => LucideIcons.messageCircle,
      VibeType.openToMeet => LucideIcons.heartHandshake,
      VibeType.building => LucideIcons.hammer,
      VibeType.sprinting => LucideIcons.zap,
      VibeType.coffee => LucideIcons.cupSoda,
      VibeType.music => LucideIcons.music,
      VibeType.running => LucideIcons.footprints,
      VibeType.foodie => LucideIcons.utensils,
      VibeType.gaming => LucideIcons.gamepad2,
      VibeType.creative => LucideIcons.palette,
    };
  }

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? ColorTokens.tangerine : ColorTokens.silver;

    return Semantics(
      label: '${vibe.label} vibe',
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: ShapeDecoration(
            color: isSelected
                ? ColorTokens.tangerine.withValues(alpha: 0.1)
                : Colors.transparent,
            shape: StadiumBorder(
              side: BorderSide(
                color: isSelected
                    ? ColorTokens.tangerine
                    : ColorTokens.silver.withValues(alpha: 0.3),
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_iconForVibe(vibe), size: 16, color: color),
              const Gap(6),
              Text(
                vibe.label,
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: color,
                ),
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
