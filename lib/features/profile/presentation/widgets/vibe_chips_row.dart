import 'package:flutter/material.dart';

import 'package:roam/core/enums/vibe_type.dart';
import 'package:roam/shared/widgets/vibe_chip.dart';

/// A Wrap of VibeChip widgets displaying the user's selected vibes.
///
/// All chips are displayed in a non-interactive, selected style.
class VibeChipsRow extends StatelessWidget {
  const VibeChipsRow({
    required this.vibes,
    super.key,
  });

  final List<String> vibes;

  @override
  Widget build(BuildContext context) {
    if (vibes.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: vibes.map((vibeStr) {
        final vibeType = VibeType.values.where(
          (v) => v.name == vibeStr,
        );
        if (vibeType.isEmpty) return const SizedBox.shrink();

        return VibeChip(
          vibe: vibeType.first,
          isSelected: true,
        );
      }).toList(),
    );
  }
}
