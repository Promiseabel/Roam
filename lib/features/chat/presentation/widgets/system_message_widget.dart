import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/features/chat/data/models/message_model.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// Displays a system message with type-specific styling.
///
/// Each system message type has its own color scheme and icon:
/// - welcome: Mint
/// - wind_down: Tangerine/amber
/// - inactive: Silver
/// - plan_nudge: Mint outline with tappable CTA
class SystemMessageWidget extends StatelessWidget {
  const SystemMessageWidget({
    required this.message,
    this.onPlanTap,
    super.key,
  });

  final MessageModel message;
  final VoidCallback? onPlanTap;

  @override
  Widget build(BuildContext context) {
    final config = _getConfig(message.type);

    Widget content;
    if (message.type == 'system_plan_nudge') {
      content = Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: ColorTokens.roamMint),
          borderRadius: BorderRadius.circular(12),
        ),
        child: GestureDetector(
          onTap: onPlanTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(config.icon, size: 16, color: config.textColor),
              const Gap(8),
              Flexible(
                child: Text(
                  'Plan something for later \u2192',
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: config.textColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      content = Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: config.bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(config.icon, size: 16, color: config.textColor),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                message.text,
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: config.textColor,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: content,
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  _SystemMessageConfig _getConfig(String type) {
    return switch (type) {
      'system_welcome' => _SystemMessageConfig(
          bgColor: ColorTokens.roamMint.withValues(alpha: 0.1),
          textColor: ColorTokens.roamMint,
          icon: LucideIcons.sparkles,
        ),
      'system_wind_down' => _SystemMessageConfig(
          bgColor: ColorTokens.tangerine.withValues(alpha: 0.1),
          textColor: ColorTokens.tangerine,
          icon: LucideIcons.clock,
        ),
      'system_inactive' => _SystemMessageConfig(
          bgColor: ColorTokens.silver.withValues(alpha: 0.1),
          textColor: ColorTokens.silver,
          icon: LucideIcons.lock,
        ),
      'system_plan_nudge' => const _SystemMessageConfig(
          bgColor: Colors.transparent,
          textColor: ColorTokens.roamMint,
          icon: LucideIcons.calendar,
        ),
      _ => _SystemMessageConfig(
          bgColor: ColorTokens.silver.withValues(alpha: 0.1),
          textColor: ColorTokens.silver,
          icon: LucideIcons.info,
        ),
    };
  }
}

class _SystemMessageConfig {
  const _SystemMessageConfig({
    required this.bgColor,
    required this.textColor,
    required this.icon,
  });

  final Color bgColor;
  final Color textColor;
  final IconData icon;
}
