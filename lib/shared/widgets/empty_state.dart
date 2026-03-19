import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/brand_gradient_button.dart';

/// A centered empty state placeholder with icon, message, and optional CTA.
class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.icon,
    required this.message,
    this.buttonLabel,
    this.onButtonTap,
    super.key,
  });

  final IconData icon;
  final String message;
  final String? buttonLabel;
  final VoidCallback? onButtonTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: ColorTokens.silver),
            const Gap(12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: ColorTokens.silver,
              ),
            ),
            if (buttonLabel != null && onButtonTap != null) ...[
              const Gap(16),
              BrandGradientButton(
                label: buttonLabel!,
                onTap: onButtonTap,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
