import 'package:flutter/material.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// An uppercase section header in SpaceMono with silver color.
class SectionHeader extends StatelessWidget {
  const SectionHeader({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(
        fontFamily: 'SpaceMono',
        fontSize: 11,
        fontWeight: FontWeight.w400,
        letterSpacing: 1.2,
        color: ColorTokens.silver,
      ),
    );
  }
}
