import 'dart:async';

import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/logic/auth_cubit.dart';
import 'package:roam/features/onboarding/logic/auth_state.dart';
import 'package:roam/features/profile/logic/profile_cubit.dart';
import 'package:roam/features/profile/logic/profile_state.dart';
import 'package:roam/features/profile/presentation/widgets/preferences_section.dart';
import 'package:roam/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:roam/features/profile/presentation/widgets/profile_banner.dart';
import 'package:roam/features/profile/presentation/widgets/vibe_chips_row.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/skeleton_layouts/profile_skeleton.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/ghost_button.dart';
import 'package:roam/shared/widgets/section_header.dart';

/// Profile tab — photo, banner, name, vibes, settings.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProfileCubit>(
      create: (_) {
        final uid = context.read<AuthCubit>().state.maybeWhen(
              authenticated: (user) => user.uid,
              orElse: () => '',
            );
        final cubit = getIt<ProfileCubit>();
        if (uid.isNotEmpty) {
          unawaited(cubit.load(uid));
        }
        return cubit;
      },
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('profile_screen'),
      backgroundColor: ColorTokens.ink,
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          state.whenOrNull(
            error: (message) => ErrorSnackbar.show(
              context,
              message,
              onRetry: () {
                final uid = context.read<AuthCubit>().state.maybeWhen(
                      authenticated: (user) => user.uid,
                      orElse: () => '',
                    );
                if (uid.isNotEmpty) {
                  unawaited(context.read<ProfileCubit>().load(uid));
                }
              },
            ),
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () => const ProfileSkeleton(),
            loading: () => const ProfileSkeleton(),
            error: (_) => const ProfileSkeleton(),
            loaded: (profile) => _ProfileContent(
              name: profile.firstName,
              photoUrl: profile.photoUrl,
              bannerUrl: profile.bannerUrl,
              vibes: profile.vibes,
            ),
          );
        },
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  const _ProfileContent({
    required this.name,
    required this.photoUrl,
    required this.bannerUrl,
    required this.vibes,
  });

  final String name;
  final String? photoUrl;
  final String? bannerUrl;
  final List<String> vibes;

  // Banner height excluding status bar content area.
  static const _bannerHeight = 200.0;
  // How far the avatar center sits above the banner bottom edge.
  static const _avatarRadius = 48.0;
  static const _avatarOverlap = 40.0;

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Banner + avatar overlay ────────────────────────────────────
          SizedBox(
            height: _bannerHeight + _avatarRadius - _avatarOverlap,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Banner
                ProfileBanner(
                  bannerUrl: bannerUrl,
                  height: _bannerHeight,
                ),

                // Edit button
                Positioned(
                  top: statusBarHeight + 8,
                  right: 8,
                  child: GhostButton(
                    label: 'Edit',
                    onTap: () => context.push('/profile/edit'),
                  ),
                ),

                // Avatar — overlaps the banner from below
                Positioned(
                  left: 16,
                  bottom: 0,
                  child: ProfileAvatar(
                    imageUrl: photoUrl,
                    radius: _avatarRadius,
                    onEditTap: () => context.push('/profile/edit'),
                  )
                      .animate()
                      .fadeIn(duration: 300.ms)
                      .scale(begin: const Offset(0.9, 0.9)),
                ),
              ],
            ),
          ),

          // ── Profile info ──────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(12),

                // Name
                Text(
                  name,
                  style: const TextStyle(
                    fontFamily: 'Syne',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: ColorTokens.cloudWhite,
                  ),
                ),

                const Gap(8),

                // Vibe chips
                VibeChipsRow(vibes: vibes)
                    .animate()
                    .fadeIn(duration: 300.ms, delay: 50.ms)
                    .slideX(begin: 0.05),

                const Gap(32),

                // ── PREFERENCES section ───────────────────────────────────
                const SectionHeader(label: 'PREFERENCES'),
                const Gap(8),

                PreferenceTile(
                  icon: LucideIcons.bell,
                  title: 'Notifications',
                  onTap: () => context.push('/profile/notifications'),
                )
                    .animate()
                    .fadeIn(duration: 300.ms)
                    .slideY(begin: 0.03),
                const Gap(8),

                PreferenceTile(
                  icon: LucideIcons.shield,
                  title: 'Privacy',
                  subtitle: 'Everyone',
                  onTap: () => context.push('/profile/privacy'),
                )
                    .animate()
                    .fadeIn(duration: 300.ms, delay: 60.ms)
                    .slideY(begin: 0.03),
                const Gap(8),

                PreferenceTile(
                  icon: LucideIcons.ban,
                  title: 'Blocked users',
                  onTap: () => context.push('/profile/blocked'),
                )
                    .animate()
                    .fadeIn(duration: 300.ms, delay: 120.ms)
                    .slideY(begin: 0.03),

                const Gap(24),

                // ── ACCOUNT section ───────────────────────────────────────
                const SectionHeader(label: 'ACCOUNT'),
                const Gap(8),

                _LogOutTile(
                  onTap: () async {
                    await HapticFeedback.lightImpact();
                    if (context.mounted) {
                      await context.read<AuthCubit>().signOut();
                    }
                  },
                )
                    .animate()
                    .fadeIn(duration: 300.ms, delay: 180.ms)
                    .slideY(begin: 0.03),
                const Gap(8),

                _DeleteAccountTile(
                  onTap: () => _confirmDeleteAccount(context),
                )
                    .animate()
                    .fadeIn(duration: 300.ms, delay: 240.ms)
                    .slideY(begin: 0.03),

                const Gap(48),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _confirmDeleteAccount(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: ColorTokens.ink3,
      title: const Text(
        'Delete your account?',
        style: TextStyle(
          fontFamily: 'Syne',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: ColorTokens.cloudWhite,
        ),
      ),
      content: const Text(
        'This will permanently delete your account, check-ins, waves, and collabs. This action cannot be undone.',
        style: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 14,
          color: ColorTokens.silver,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text(
            'Cancel',
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: ColorTokens.silver,
            ),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: const Text(
            'Delete Account',
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: ColorTokens.hotPink,
            ),
          ),
        ),
      ],
    ),
  );

  if (confirmed != true || !context.mounted) return;

  try {
    await HapticFeedback.lightImpact();
    final callable =
        FirebaseFunctions.instance.httpsCallable('onAccountDeletion');
    await callable.call<dynamic>();

    if (context.mounted) {
      await context.read<AuthCubit>().signOut();
    }
  } on Exception catch (e) {
    AppLogger.error('Delete account failed: $e', tag: 'ProfileScreen');
    if (context.mounted) {
      ErrorSnackbar.show(context, 'Failed to delete account. Please try again.');
    }
  }
}

class _LogOutTile extends StatelessWidget {
  const _LogOutTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: ColorTokens.inkSurface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Row(
          children: [
            Icon(LucideIcons.logOut, size: 20, color: ColorTokens.hotPink),
            Gap(12),
            Text(
              'Log out',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ColorTokens.hotPink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeleteAccountTile extends StatelessWidget {
  const _DeleteAccountTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: ColorTokens.inkSurface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Row(
          children: [
            Icon(LucideIcons.trash2, size: 20, color: ColorTokens.hotPink),
            Gap(12),
            Text(
              'Delete account',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ColorTokens.hotPink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
