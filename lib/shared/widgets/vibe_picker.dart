import 'package:flutter/material.dart';

import 'package:roam/core/enums/vibe_type.dart';
import 'package:roam/shared/widgets/vibe_chip.dart';

/// A [Wrap] of [VibeChip]s allowing the user to select vibes.
///
/// Enforces [maxSelectable] and shows a SnackBar toast when the limit
/// is reached.
class VibePicker extends StatelessWidget {
  const VibePicker({
    required this.vibes,
    required this.selectedVibes,
    required this.onVibeToggled,
    this.maxSelectable = 4,
    super.key,
  });

  final List<VibeType> vibes;
  final Set<VibeType> selectedVibes;
  final ValueChanged<VibeType> onVibeToggled;
  final int maxSelectable;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Vibe picker',
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: vibes.map((vibe) {
          final isSelected = selectedVibes.contains(vibe);
          return VibeChip(
            vibe: vibe,
            isSelected: isSelected,
            onTap: () {
              if (!isSelected && selectedVibes.length >= maxSelectable) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Max $maxSelectable vibes selected'),
                    duration: const Duration(seconds: 2),
                  ),
                );
                return;
              }
              onVibeToggled(vibe);
            },
          );
        }).toList(),
      ),
    );
  }
}
