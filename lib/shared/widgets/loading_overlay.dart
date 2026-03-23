import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// A full-screen overlay with a centered loading indicator and optional message.
class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay({this.message, super.key});

  final String? message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: message ?? 'Loading',
      child: ColoredBox(
        color: ColorTokens.ink.withValues(alpha: 0.5),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator.adaptive(
                valueColor:
                    AlwaysStoppedAnimation<Color>(ColorTokens.tangerine),
              ),
              if (message != null) ...[
                const Gap(16),
                Text(
                  message!,
                  style: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ColorTokens.cloudWhite,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
