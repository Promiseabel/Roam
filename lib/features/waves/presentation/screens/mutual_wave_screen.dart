import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/user_avatar.dart';

/// Mutual wave celebration screen — auto-navigates to chat.
///
/// Shown when a wave becomes mutual (both users waved at each other).
/// Presents an animated celebration with avatars and a glow ring,
/// then auto-navigates to the spontaneous collab chat after 2s.
class MutualWaveScreen extends StatefulWidget {
  const MutualWaveScreen({
    required this.waveId,
    required this.collabId,
    required this.otherUserName,
    this.otherUserPhotoUrl,
    this.currentUserPhotoUrl,
    super.key,
  });

  final String waveId;
  final String collabId;
  final String otherUserName;
  final String? otherUserPhotoUrl;
  final String? currentUserPhotoUrl;

  @override
  State<MutualWaveScreen> createState() => _MutualWaveScreenState();
}

class _MutualWaveScreenState extends State<MutualWaveScreen> {
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    // Auto-navigate to chat after 2s celebration
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (mounted && !_navigated) {
        _navigated = true;
        context.go('/collabs/${widget.collabId}/chat');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('mutual_wave_screen'),
      backgroundColor: ColorTokens.ink,
      body: SafeArea(
        child: Semantics(
          label:
              'Mutual wave with ${widget.otherUserName}. Chat is now open. Navigating to chat.',
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // -- Celebration container with Mint glow ring --
                _buildGlowRing(),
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
                  'You and ${widget.otherUserName} both waved. Chat is now open!',
                  style: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: ColorTokens.silver,
                  ),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 1000.ms, duration: 300.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Builds the 160x160 celebration container with a pulsing Mint glow ring,
  /// overlapping user avatars, and an animated handshake emoji.
  Widget _buildGlowRing() {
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
                imageUrl: widget.currentUserPhotoUrl,
                radius: 24,
                borderColor: ColorTokens.roamCoral,
                borderWidth: 2,
              )
                  .animate()
                  .fadeIn(duration: 300.ms)
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1, 1),
                  ),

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
                imageUrl: widget.otherUserPhotoUrl,
                radius: 24,
                borderColor: ColorTokens.roamCoral,
                borderWidth: 2,
              )
                  .animate()
                  .fadeIn(duration: 300.ms)
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1, 1),
                  ),
            ],
          ),
        ],
      ),
    );
  }
}
