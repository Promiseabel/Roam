import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Inline CTA for suggesting users plan something for later.
///
/// Appears in read-only chat footer or as a system message action.
class PlanSomethingCta extends StatelessWidget {
  const PlanSomethingCta({
    required this.onTap,
    super.key,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: const SizedBox(
        height: 48,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Plan something for later \u2192',
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: ColorTokens.roamMint,
            ),
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 500.ms, duration: 300.ms)
        .scale(begin: const Offset(0.95, 0.95), duration: 300.ms);
  }
}
