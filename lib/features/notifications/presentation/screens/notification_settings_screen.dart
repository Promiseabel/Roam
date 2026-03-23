import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:get_it/get_it.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:roam/features/notifications/data/models/notification_settings_model.dart';
import 'package:roam/features/notifications/logic/notification_settings_cubit.dart';
import 'package:roam/features/notifications/logic/notification_settings_state.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/section_header.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Notification settings screen — toggle push notification categories.
class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<NotificationSettingsCubit>()..load(),
      child: Scaffold(
        key: const ValueKey('notification_settings_screen'),
        appBar: AppBar(
          leading: const BackButton(),
          title: const Text('Notifications'),
        ),
        body: BlocConsumer<NotificationSettingsCubit,
            NotificationSettingsState>(
          listener: (context, state) {
            state.whenOrNull(
              error: (message) => ErrorSnackbar.show(context, message),
            );
          },
          builder: (context, state) {
            return state.when(
              initial: () => const _SettingsSkeleton(),
              loading: () => const _SettingsSkeleton(),
              loaded: (settings) => _SettingsBody(settings: settings),
              error: (_) => const _SettingsSkeleton(),
            );
          },
        ),
      ),
    );
  }
}

class _SettingsBody extends StatelessWidget {
  const _SettingsBody({required this.settings});

  final NotificationSettingsModel settings;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationSettingsCubit>();
    final enabled = settings.masterToggle;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Master toggle card
          _MasterToggleCard(
            isOn: settings.masterToggle,
            onToggle: () {
              unawaited(HapticFeedback.lightImpact());
              cubit.toggleMaster();
            },
          ).animate().fadeIn(duration: 300.ms),
          const Gap(24),

          // Waves section
          const SectionHeader(label: 'Waves'),
          const Gap(8),
          _NotificationToggleRow(
            icon: LucideIcons.target,
            title: 'Wave received',
            subtitle: 'Someone waved at you',
            value: settings.waveReceived,
            enabled: enabled,
            onToggle: () => cubit.toggleSetting('waveReceived'),
          ),
          _NotificationToggleRow(
            icon: LucideIcons.users,
            title: 'Mutual wave',
            subtitle: 'Someone waved back',
            value: settings.waveMutual,
            enabled: enabled,
            onToggle: () => cubit.toggleSetting('waveMutual'),
          ),
          const Gap(16),

          // Collabs section
          const SectionHeader(label: 'Collabs'),
          const Gap(8),
          _NotificationToggleRow(
            icon: LucideIcons.userPlus,
            title: 'Collab request',
            subtitle: 'Someone proposed a Collab',
            value: settings.collabProposed,
            enabled: enabled,
            onToggle: () => cubit.toggleSetting('collabProposed'),
          ),
          _NotificationToggleRow(
            icon: LucideIcons.check,
            title: 'Collab confirmed',
            subtitle: 'Your Collab was accepted',
            value: settings.collabConfirmed,
            enabled: enabled,
            onToggle: () => cubit.toggleSetting('collabConfirmed'),
          ),
          _NotificationToggleRow(
            icon: LucideIcons.clock,
            title: 'Collab reminder',
            subtitle: '30 min before your meetup',
            value: settings.collabReminder,
            enabled: enabled,
            onToggle: () => cubit.toggleSetting('collabReminder'),
          ),
          const Gap(16),

          // Chat section
          const SectionHeader(label: 'Chat'),
          const Gap(8),
          _NotificationToggleRow(
            icon: LucideIcons.messageSquare,
            title: 'New message',
            subtitle: 'Message in a Collab chat',
            value: settings.messageReceived,
            enabled: enabled,
            onToggle: () => cubit.toggleSetting('messageReceived'),
          ),
          const Gap(16),

          // Events section
          const SectionHeader(label: 'Events'),
          const Gap(8),
          _NotificationToggleRow(
            icon: LucideIcons.calendar,
            title: 'Event starting soon',
            subtitle: 'An event you joined is starting',
            value: settings.eventStartingSoon,
            enabled: enabled,
            onToggle: () => cubit.toggleSetting('eventStartingSoon'),
          ),
        ]
            .animate(interval: 40.ms)
            .fadeIn(duration: 300.ms)
            .slideY(begin: 0.05, end: 0, duration: 300.ms),
      ),
    );
  }
}

/// Gradient master toggle card.
class _MasterToggleCard extends StatelessWidget {
  const _MasterToggleCard({
    required this.isOn,
    required this.onToggle,
  });

  final bool isOn;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [ColorTokens.hotPink, ColorTokens.tangerine],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.bell, color: ColorTokens.cloudWhite, size: 24),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'All notifications',
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: ColorTokens.cloudWhite,
                  ),
                ),
                Text(
                  'Turn off to mute everything',
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 13,
                    color: ColorTokens.cloudWhite.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
          Semantics(
            label: 'Toggle all notifications',
            child: Switch(
              value: isOn,
              onChanged: (_) => onToggle(),
              activeThumbColor: ColorTokens.cloudWhite,
              activeTrackColor: ColorTokens.cloudWhite.withValues(alpha: 0.3),
            ),
          ),
        ],
      ),
    );
  }
}

/// Individual notification toggle row.
class _NotificationToggleRow extends StatelessWidget {
  const _NotificationToggleRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.enabled,
    required this.onToggle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final bool enabled;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$title: $subtitle',
      toggled: value,
      child: AnimatedOpacity(
        opacity: enabled ? 1.0 : 0.4,
        duration: const Duration(milliseconds: 200),
        child: SizedBox(
          height: 56,
          child: Row(
            children: [
              Icon(icon, color: ColorTokens.silver, size: 20),
              const Gap(12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontFamily: 'DMSans',
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: ColorTokens.cloudWhite,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 13,
                        color: ColorTokens.silver,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: value,
                onChanged: enabled ? (_) => onToggle() : null,
                activeThumbColor: ColorTokens.tangerine,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Skeleton loading state for notification settings.
class _SettingsSkeleton extends StatelessWidget {
  const _SettingsSkeleton();

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fake master toggle card
            Container(
              height: 72,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: ColorTokens.ink3,
              ),
            ),
            const Gap(24),
            const Text('WAVES'),
            const Gap(8),
            ...List.generate(2, (_) => const _SkeletonRow()),
            const Gap(16),
            const Text('COLLABS'),
            const Gap(8),
            ...List.generate(3, (_) => const _SkeletonRow()),
            const Gap(16),
            const Text('CHAT'),
            const Gap(8),
            const _SkeletonRow(),
            const Gap(16),
            const Text('EVENTS'),
            const Gap(8),
            const _SkeletonRow(),
          ],
        ),
      ),
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 56,
      child: Row(
        children: [
          Icon(LucideIcons.bell, size: 20),
          Gap(12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Toggle setting name'),
                Text('Setting description here'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
