import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/features/collabs/data/models/collab_model.dart';
import 'package:roam/features/collabs/logic/collab_detail_cubit.dart';
import 'package:roam/features/collabs/logic/collab_detail_state.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/outline_button.dart' as roam;
import 'package:skeletonizer/skeletonizer.dart';

/// Confirmed planned collab — details + chat unlock.
class CollabConfirmedScreen extends StatelessWidget {
  const CollabConfirmedScreen({required this.collabId, super.key});

  final String collabId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CollabDetailCubit>(
      create: (_) {
        final cubit = getIt<CollabDetailCubit>();
        unawaited(cubit.load(collabId));
        return cubit;
      },
      child: _CollabConfirmedView(collabId: collabId),
    );
  }
}

class _CollabConfirmedView extends StatelessWidget {
  const _CollabConfirmedView({required this.collabId});

  final String collabId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('collab_confirmed_screen'),
      backgroundColor: ColorTokens.ink,
      body: SafeArea(
        child: BlocConsumer<CollabDetailCubit, CollabDetailState>(
          listener: (context, state) {
            state.whenOrNull(
              error: (message) => ErrorSnackbar.show(context, message),
            );
          },
          builder: (context, state) {
            return state.when(
              loading: _buildSkeleton,
              loaded: (collab) => _buildContent(context, collab),
              confirmed: (collab) => _buildContent(context, collab),
              confirming: _buildSkeleton,
              declined: () => const SizedBox.shrink(),
              error: (_) => const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSkeleton() {
    return Skeletonizer(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            const Gap(32),
            Skeleton.leaf(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: ColorTokens.inkSurface,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            const Gap(24),
            Skeleton.leaf(
              child: Container(
                height: 28,
                width: 200,
                decoration: BoxDecoration(
                  color: ColorTokens.inkSurface,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const Gap(8),
            Skeleton.leaf(
              child: Container(
                height: 18,
                width: 260,
                decoration: BoxDecoration(
                  color: ColorTokens.inkSurface,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const Gap(32),
            Skeleton.leaf(
              child: Container(
                height: 100,
                decoration: BoxDecoration(
                  color: ColorTokens.inkSurface,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            const Gap(16),
            Skeleton.leaf(
              child: Container(
                height: 64,
                decoration: BoxDecoration(
                  color: ColorTokens.inkSurface,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, CollabModel collab) {
    final partnerName = collab.recipientName;
    final partnerPhotoUrl = collab.recipientPhotoUrl;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        children: [
          const Gap(32),
          // Success icon
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: ColorTokens.jade.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            alignment: Alignment.center,
            child: const Text(
              '\u{1F91D}',
              style: TextStyle(fontSize: 40),
            ),
          )
              .animate()
              .scale(
                begin: const Offset(0.5, 0.5),
                end: const Offset(1, 1),
                duration: 400.ms,
                curve: Curves.elasticOut,
              )
              .fadeIn(duration: 300.ms),
          const Gap(24),
          // Title
          const Text(
            'Plan confirmed!',
            style: TextStyle(
              fontFamily: 'Syne',
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: ColorTokens.cloudWhite,
            ),
          ).animate().fadeIn(duration: 300.ms, delay: 150.ms),
          const Gap(8),
          Text(
            'Chat is now unlocked. See you at ${collab.when}.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'DMSans',
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: ColorTokens.silver,
            ),
          ).animate().fadeIn(duration: 300.ms, delay: 250.ms),
          const Gap(32),
          // Detail card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ColorTokens.inkSurface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                _DetailRow(
                  icon: LucideIcons.mapPin,
                  label: 'Where',
                  value: collab.where,
                ),
                const Divider(color: ColorTokens.ink3, height: 24),
                _DetailRow(
                  icon: LucideIcons.clock,
                  label: 'When',
                  value: collab.when,
                ),
              ],
            ),
          )
              .animate()
              .fadeIn(duration: 300.ms, delay: 350.ms)
              .slideY(
                begin: 0.05,
                duration: 300.ms,
                delay: 350.ms,
                curve: Curves.easeOut,
              ),
          const Gap(16),
          // Chat unlock card
          GestureDetector(
            onTap: () =>
                unawaited(context.push('/collabs/$collabId/chat')),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ColorTokens.jade.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(
                    LucideIcons.messageSquare,
                    size: 24,
                    color: ColorTokens.jade,
                  ),
                  const Gap(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Chat unlocked with $partnerName',
                          style: const TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: ColorTokens.cloudWhite,
                          ),
                        ),
                        const Gap(2),
                        const Text(
                          'Stays open while plan is active',
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: ColorTokens.silver,
                          ),
                        ),
                      ],
                    ),
                  ),
                  roam.OutlineButton(
                    label: 'Open \u2192',
                    onTap: () =>
                        unawaited(context.push('/collabs/$collabId/chat')),
                  ),
                ],
              ),
            ),
          )
              .animate()
              .fadeIn(duration: 300.ms, delay: 450.ms)
              .slideY(
                begin: 0.05,
                duration: 300.ms,
                delay: 450.ms,
                curve: Curves.easeOut,
              ),
          const Gap(16),
          // Call tile
          _ActionTile(
            icon: LucideIcons.phone,
            title: 'Call $partnerName',
            subtitle: 'Available anytime',
            onTap: () {
              final uri = Uri(
                path: '/collabs/$collabId/call',
                queryParameters: {
                  'isVideo': 'false',
                  'partnerName': partnerName,
                  if (partnerPhotoUrl != null)
                    'partnerPhotoUrl': partnerPhotoUrl,
                },
              );
              unawaited(context.push(uri.toString()));
            },
          )
              .animate()
              .fadeIn(duration: 300.ms, delay: 550.ms)
              .slideY(
                begin: 0.05,
                duration: 300.ms,
                delay: 550.ms,
                curve: Curves.easeOut,
              ),
          const Gap(8),
          // Video tile
          _ActionTile(
            icon: LucideIcons.video,
            title: 'Video meet',
            subtitle: 'Available anytime',
            onTap: () {
              final uri = Uri(
                path: '/collabs/$collabId/call',
                queryParameters: {
                  'isVideo': 'true',
                  'partnerName': partnerName,
                  if (partnerPhotoUrl != null)
                    'partnerPhotoUrl': partnerPhotoUrl,
                },
              );
              unawaited(context.push(uri.toString()));
            },
          )
              .animate()
              .fadeIn(duration: 300.ms, delay: 650.ms)
              .slideY(
                begin: 0.05,
                duration: 300.ms,
                delay: 650.ms,
                curve: Curves.easeOut,
              ),
          const Gap(32),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: ColorTokens.silver),
        const Gap(8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: ColorTokens.silver,
              ),
            ),
            const Gap(2),
            Text(
              value,
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: ColorTokens.cloudWhite,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ColorTokens.inkSurface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: ColorTokens.jade),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: ColorTokens.cloudWhite,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: ColorTokens.silver,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              LucideIcons.chevronRight,
              size: 16,
              color: ColorTokens.silver,
            ),
          ],
        ),
      ),
    );
  }
}
