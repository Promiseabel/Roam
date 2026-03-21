import 'dart:async' show Timer, unawaited;

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/core/services/call_service.dart';
import 'package:roam/features/collabs/logic/call_cubit.dart';
import 'package:roam/features/collabs/logic/call_state.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/user_avatar.dart';

/// Full-screen call screen for voice and video calls within a collab.
class CallScreen extends StatelessWidget {
  const CallScreen({
    required this.collabId,
    required this.isVideo,
    required this.partnerName,
    this.partnerPhotoUrl,
    super.key,
  });

  final String collabId;
  final bool isVideo;
  final String partnerName;
  final String? partnerPhotoUrl;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CallCubit>(
      create: (_) {
        final cubit = getIt<CallCubit>();
        unawaited(
          cubit.startCall(
            collabId: collabId,
            isVideo: isVideo,
            partnerName: partnerName,
          ),
        );
        return cubit;
      },
      child: _CallView(
        partnerName: partnerName,
        partnerPhotoUrl: partnerPhotoUrl,
      ),
    );
  }
}

class _CallView extends StatelessWidget {
  const _CallView({
    required this.partnerName,
    required this.partnerPhotoUrl,
  });

  final String partnerName;
  final String? partnerPhotoUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('call_screen'),
      backgroundColor: ColorTokens.ink,
      body: BlocConsumer<CallCubit, CallState>(
        listener: (context, state) {
          if (state is CallEnded) {
            Timer(const Duration(milliseconds: 1500), () {
              if (context.mounted) context.pop();
            });
          }
          if (state is CallError) {
            ErrorSnackbar.show(context, state.message);
            Timer(const Duration(milliseconds: 1500), () {
              if (context.mounted) context.pop();
            });
          }
        },
        builder: (context, state) {
          return switch (state) {
            CallConnecting() => _ConnectingView(
                partnerName: partnerName,
                partnerPhotoUrl: partnerPhotoUrl,
              ),
            CallInCall() => state.isVideo
                ? _VideoCallView(state: state, partnerName: partnerName)
                : _VoiceCallView(
                    state: state,
                    partnerName: partnerName,
                    partnerPhotoUrl: partnerPhotoUrl,
                  ),
            CallEnded() => const _EndedView(),
            CallError() => const _EndedView(),
            CallIdle() => const SizedBox.shrink(),
          };
        },
      ),
    );
  }
}

// ── Connecting ──────────────────────────────────────────────────────────────

class _ConnectingView extends StatelessWidget {
  const _ConnectingView({
    required this.partnerName,
    required this.partnerPhotoUrl,
  });

  final String partnerName;
  final String? partnerPhotoUrl;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            UserAvatar(imageUrl: partnerPhotoUrl, radius: 60)
                .animate(onPlay: (c) => c.repeat())
                .scale(
                  begin: const Offset(1, 1),
                  end: const Offset(1.05, 1.05),
                  duration: 1000.ms,
                  curve: Curves.easeInOut,
                )
                .then()
                .scale(
                  begin: const Offset(1.05, 1.05),
                  end: const Offset(1, 1),
                  duration: 1000.ms,
                  curve: Curves.easeInOut,
                ),
            const Gap(24),
            Text(
              partnerName,
              style: const TextStyle(
                fontFamily: 'Syne',
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: ColorTokens.cloudWhite,
              ),
            ),
            const Gap(8),
            const Text(
              'Calling...',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: ColorTokens.silver,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Voice Call ───────────────────────────────────────────────────────────────

class _VoiceCallView extends StatelessWidget {
  const _VoiceCallView({
    required this.state,
    required this.partnerName,
    required this.partnerPhotoUrl,
  });

  final CallInCall state;
  final String partnerName;
  final String? partnerPhotoUrl;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const Spacer(),
          UserAvatar(imageUrl: partnerPhotoUrl, radius: 60),
          const Gap(24),
          Text(
            partnerName,
            style: const TextStyle(
              fontFamily: 'Syne',
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: ColorTokens.cloudWhite,
            ),
          ),
          const Gap(8),
          Text(
            _formatDuration(state.durationSeconds),
            style: const TextStyle(
              fontFamily: 'SpaceMono',
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: ColorTokens.silver,
            ),
          ),
          const Gap(48),
          _VoiceControls(state: state),
          const Spacer(),
        ],
      ),
    );
  }
}

class _VoiceControls extends StatelessWidget {
  const _VoiceControls({required this.state});

  final CallInCall state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CallCubit>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ControlButton(
          icon: state.isMuted ? LucideIcons.micOff : LucideIcons.mic,
          isActive: state.isMuted,
          onTap: cubit.toggleMute,
        ),
        const Gap(24),
        _EndCallButton(
          onTap: () {
            unawaited(HapticFeedback.mediumImpact());
            unawaited(cubit.endCall());
          },
        ),
        const Gap(24),
        _ControlButton(
          icon: state.isSpeakerOn
              ? LucideIcons.volume2
              : LucideIcons.volumeX,
          isActive: !state.isSpeakerOn,
          onTap: cubit.toggleSpeaker,
        ),
      ],
    );
  }
}

// ── Video Call ───────────────────────────────────────────────────────────────

class _VideoCallView extends StatelessWidget {
  const _VideoCallView({
    required this.state,
    required this.partnerName,
  });

  final CallInCall state;
  final String partnerName;

  @override
  Widget build(BuildContext context) {
    final callService = getIt<CallService>();
    final engine = callService.engine;

    return Stack(
      children: [
        // Remote video (full screen)
        if (state.remoteUid != null && engine != null)
          Positioned.fill(
            child: AgoraVideoView(
              controller: VideoViewController.remote(
                rtcEngine: engine,
                canvas: VideoCanvas(uid: state.remoteUid ?? 0),
                connection: RtcConnection(
                  channelId: 'collab_${callService.currentCollabId}',
                ),
              ),
            ),
          )
        else
          const Positioned.fill(
            child: Center(
              child: Text(
                'Waiting for partner...',
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: ColorTokens.silver,
                ),
              ),
            ),
          ),

        // Local preview (top-right)
        if (engine != null && state.isCameraOn)
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            right: 16,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                width: 120,
                height: 160,
                child: AgoraVideoView(
                  controller: VideoViewController(
                    rtcEngine: engine,
                    canvas: const VideoCanvas(uid: 0),
                  ),
                ),
              ),
            ),
          ),

        // Partner name overlay (top-left)
        Positioned(
          top: MediaQuery.of(context).padding.top + 16,
          left: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                partnerName,
                style: const TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: ColorTokens.cloudWhite,
                  shadows: [
                    Shadow(blurRadius: 8, color: Colors.black54),
                  ],
                ),
              ),
              const Gap(4),
              Text(
                _formatDuration(state.durationSeconds),
                style: const TextStyle(
                  fontFamily: 'SpaceMono',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: ColorTokens.silver,
                  shadows: [
                    Shadow(blurRadius: 8, color: Colors.black54),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Bottom controls
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: _VideoControls(state: state),
            ),
          ),
        ),
      ],
    );
  }
}

class _VideoControls extends StatelessWidget {
  const _VideoControls({required this.state});

  final CallInCall state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CallCubit>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ControlButton(
          icon: state.isMuted ? LucideIcons.micOff : LucideIcons.mic,
          isActive: state.isMuted,
          onTap: cubit.toggleMute,
        ),
        const Gap(24),
        _ControlButton(
          icon: state.isCameraOn
              ? LucideIcons.camera
              : LucideIcons.cameraOff,
          isActive: !state.isCameraOn,
          onTap: cubit.toggleCamera,
        ),
        const Gap(24),
        _EndCallButton(
          onTap: () {
            unawaited(HapticFeedback.mediumImpact());
            unawaited(cubit.endCall());
          },
        ),
      ],
    );
  }
}

// ── Ended ────────────────────────────────────────────────────────────────────

class _EndedView extends StatelessWidget {
  const _EndedView();

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text(
          'Call ended',
          style: TextStyle(
            fontFamily: 'Syne',
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: ColorTokens.cloudWhite,
          ),
        ),
      ),
    );
  }
}

// ── Shared Controls ──────────────────────────────────────────────────────────

class _ControlButton extends StatelessWidget {
  const _ControlButton({
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        unawaited(HapticFeedback.lightImpact());
        onTap();
      },
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: isActive
              ? ColorTokens.cloudWhite.withValues(alpha: 0.2)
              : ColorTokens.inkSurface,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          size: 24,
          color: ColorTokens.cloudWhite,
        ),
      ),
    );
  }
}

class _EndCallButton extends StatelessWidget {
  const _EndCallButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 64,
        height: 64,
        decoration: const BoxDecoration(
          color: ColorTokens.hotPink,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: const Icon(
          LucideIcons.phoneOff,
          size: 28,
          color: ColorTokens.cloudWhite,
        ),
      ),
    )
        .animate()
        .scale(
          begin: const Offset(1, 1),
          end: const Offset(0.96, 0.96),
          duration: 100.ms,
        )
        .then()
        .scale(
          begin: const Offset(0.96, 0.96),
          end: const Offset(1, 1),
          duration: 100.ms,
        );
  }
}

// ── Helpers ──────────────────────────────────────────────────────────────────

String _formatDuration(int totalSeconds) {
  final minutes = totalSeconds ~/ 60;
  final seconds = totalSeconds % 60;
  return '${minutes.toString().padLeft(2, '0')}:'
      '${seconds.toString().padLeft(2, '0')}';
}
