import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/brand_gradient_button.dart';
import 'package:roam/shared/widgets/user_avatar.dart';

/// Mutual wave celebration screen -- unlocks the Collab CTA.
///
/// Shown when a wave becomes mutual (both users waved at each other).
/// Presents an animated celebration with avatars, a glow ring,
/// and the option to propose a Collab or skip.
class MutualWaveScreen extends StatelessWidget {
  const MutualWaveScreen({
    required this.waveId,
    required this.otherUserName,
    this.otherUserPhotoUrl,
    this.currentUserPhotoUrl,
    super.key,
  });

  final String waveId;
  final String otherUserName;
  final String? otherUserPhotoUrl;
  final String? currentUserPhotoUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('mutual_wave_screen'),
      backgroundColor: ColorTokens.ink,
      body: SafeArea(
        child: Semantics(
          label:
              'Mutual wave with $otherUserName. You can now propose a collab.',
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // -- Celebration container with Mint glow ring --
                _buildGlowRing(context),
                const Gap(32),

                // -- Title --
                const Text(
                  "It's a mutual wave!",
                  style: TextStyle(
                    fontFamily: 'Syne',
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: ColorTokens.cloudWhite,
                  ),
                )
                    .animate()
                    .fadeIn(delay: 800.ms, duration: 400.ms)
                    .slideY(begin: 0.1, end: 0),
                const Gap(8),

                // -- Description --
                Text(
                  'You and $otherUserName both waved.',
                  style: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: ColorTokens.silver,
                  ),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 1000.ms, duration: 300.ms),
                const Gap(4),
                const Text(
                  'Want to make it a Collab?',
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: ColorTokens.silver,
                  ),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 1000.ms, duration: 300.ms),
                const Gap(40),

                // -- CTA button --
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: SizedBox(
                    width: double.infinity,
                    child: Semantics(
                      label: 'Propose a collab with $otherUserName',
                      button: true,
                      child: BrandGradientButton(
                        key: const ValueKey('propose_collab_cta'),
                        label: 'Propose a Collab',
                        icon: LucideIcons.users,
                        onTap: () => context.push('/collabs/propose/$waveId'),
                      ),
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(delay: 1200.ms, duration: 400.ms)
                    .slideY(begin: 0.1, end: 0),
                const Gap(12),

                // -- "or" divider --
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 1,
                          color: ColorTokens.ink3,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'or',
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: ColorTokens.silver,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 1,
                          color: ColorTokens.ink3,
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 1400.ms, duration: 300.ms),
                const Gap(12),

                // -- Skip button --
                Semantics(
                  label: 'Skip proposing a collab for now',
                  button: true,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      minimumSize: const Size(48, 48),
                    ),
                    child: const Text(
                      'Skip for now',
                      style: TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: ColorTokens.silver,
                      ),
                    ),
                  ),
                ).animate().fadeIn(delay: 1400.ms, duration: 300.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Builds the 160x160 celebration container with a pulsing Mint glow ring,
  /// overlapping user avatars, and an animated handshake emoji.
  Widget _buildGlowRing(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // -- Mint glow ring --
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: ColorTokens.roamMint,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: ColorTokens.roamMint.withValues(alpha: 0.3),
                  spreadRadius: 8,
                  blurRadius: 24,
                ),
              ],
            ),
          )
              .animate(
                onPlay: (controller) => controller.repeat(reverse: true),
              )
              .shimmer(
                color: ColorTokens.roamMint.withValues(alpha: 0.2),
                duration: 2000.ms,
              ),

          // -- Avatars row --
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Current user avatar
              UserAvatar(
                imageUrl: currentUserPhotoUrl,
                radius: 24,
                borderColor: ColorTokens.roamCoral,
                borderWidth: 2,
              )
                  .animate()
                  .fadeIn(duration: 300.ms)
                  .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),

              // Handshake emoji with elastic entrance
              Transform.translate(
                offset: const Offset(-8, 0),
                child: const Text(
                  '\u{1F91D}',
                  style: TextStyle(fontSize: 32),
                )
                    .animate()
                    .scale(
                      begin: Offset.zero,
                      end: const Offset(1, 1),
                      curve: Curves.elasticOut,
                      duration: 600.ms,
                      delay: 400.ms,
                    ),
              ),

              // Other user avatar
              UserAvatar(
                imageUrl: otherUserPhotoUrl,
                radius: 24,
                borderColor: ColorTokens.roamCoral,
                borderWidth: 2,
              )
                  .animate()
                  .fadeIn(duration: 300.ms)
                  .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),
            ],
          ),
        ],
      ),
    );
  }
}
