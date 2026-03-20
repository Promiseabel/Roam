import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Confirmation screen shown after successfully sending a wave.
///
/// Displays an animated wave emoji with ripple rings, informational
/// cards about wave mechanics, and a ghost button to return to the venue.
class WaveSentScreen extends StatelessWidget {
  const WaveSentScreen({
    required this.waveId,
    this.recipientName,
    this.recipientPhotoUrl,
    super.key,
  });

  final String waveId;
  final String? recipientName;
  final String? recipientPhotoUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('wave_sent_screen'),
      backgroundColor: ColorTokens.ink,
      body: SafeArea(
        child: Semantics(
          label: 'Wave sent confirmation screen',
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // -- Ripple animation container with emoji --
                  const _WaveEmojiWithRipples(),
                  const Gap(24),

                  // -- Title --
                  const Text(
                    'Wave sent!',
                    style: TextStyle(
                      fontFamily: 'Syne',
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: ColorTokens.cloudWhite,
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 300.ms, duration: 400.ms)
                      .slideY(begin: 0.1, end: 0),
                  const Gap(8),

                  // -- Description --
                  const Text(
                    "If they wave back, you'll get the chance to Collab.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: ColorTokens.silver,
                    ),
                  ).animate().fadeIn(delay: 500.ms, duration: 300.ms),
                  const Gap(32),

                  // -- Info cards container --
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: ColorTokens.inkSurface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      children: [
                        _InfoRow(
                          icon: LucideIcons.timer,
                          text: 'Expires in 2 hours',
                        ),
                        Gap(12),
                        _InfoRow(
                          icon: LucideIcons.users,
                          text: 'Mutual wave \u2192 Collab unlocks',
                        ),
                        Gap(12),
                        _InfoRow(
                          icon: LucideIcons.messageSquare,
                          text: 'Chat unlocks after Collab confirmed',
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 700.ms, duration: 300.ms)
                      .slideY(begin: 0.05, end: 0),
                  const Gap(32),

                  // -- Ghost button (back to venue) --
                  Semantics(
                    label: 'Return to venue detail',
                    button: true,
                    child: TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: TextButton.styleFrom(
                        backgroundColor:
                            ColorTokens.cloudWhite.withValues(alpha: 0.07),
                        foregroundColor: ColorTokens.cloudWhite,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 13,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100),
                        ),
                        minimumSize: const Size(0, 48),
                      ),
                      child: const Text(
                        'Back to venue',
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: ColorTokens.cloudWhite,
                        ),
                      ),
                    ),
                  ).animate().fadeIn(delay: 1000.ms),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Animated wave emoji with expanding ripple rings behind it.
class _WaveEmojiWithRipples extends StatelessWidget {
  const _WaveEmojiWithRipples();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // -- Ripple rings --
          for (int i = 0; i < 3; i++)
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: ColorTokens.roamCoral
                      .withValues(alpha: 0.2 - i * 0.06),
                  width: 2,
                ),
              ),
            )
                .animate(onPlay: (controller) => controller.repeat())
                .scale(
                  begin: const Offset(1, 1),
                  end: Offset(1.5 + i * 0.3, 1.5 + i * 0.3),
                  duration: 2000.ms,
                  delay: Duration(milliseconds: i * 400),
                )
                .fadeOut(
                  duration: 2000.ms,
                  delay: Duration(milliseconds: i * 400),
                ),

          // -- Emoji container --
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorTokens.inkSurface,
              border: Border.all(
                color: ColorTokens.roamCoral,
                width: 3,
              ),
            ),
            child: const Center(
              child: Text(
                '\u{1F44B}',
                style: TextStyle(fontSize: 48),
              ),
            ),
          )
              .animate()
              .scale(
                begin: const Offset(0.8, 0.8),
                end: const Offset(1, 1),
                duration: 600.ms,
                curve: Curves.elasticOut,
              ),
        ],
      ),
    );
  }
}

/// A single row inside the info card: icon + text.
class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: ColorTokens.silver),
        const Gap(12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontFamily: 'DMSans',
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: ColorTokens.silver,
            ),
          ),
        ),
      ],
    );
  }
}
