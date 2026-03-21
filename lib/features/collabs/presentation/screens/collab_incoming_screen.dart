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
import 'package:roam/features/collabs/presentation/widgets/collab_status_badge.dart';
import 'package:roam/features/collabs/presentation/widgets/vote_button.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/brand_gradient_button.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/outline_button.dart' as roam;
import 'package:roam/shared/widgets/user_avatar.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Incoming planned collab — confirm or decline.
class CollabIncomingScreen extends StatefulWidget {
  const CollabIncomingScreen({required this.collabId, super.key});

  final String collabId;

  @override
  State<CollabIncomingScreen> createState() => _CollabIncomingScreenState();
}

class _CollabIncomingScreenState extends State<CollabIncomingScreen> {
  bool _whereAccepted = false;
  bool _whenAccepted = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CollabDetailCubit>(
      create: (_) {
        final cubit = getIt<CollabDetailCubit>();
        unawaited(cubit.load(widget.collabId));
        return cubit;
      },
      child: Scaffold(
        key: const ValueKey('collab_incoming_screen'),
        backgroundColor: ColorTokens.ink,
        body: SafeArea(
          child: BlocConsumer<CollabDetailCubit, CollabDetailState>(
            listener: (context, state) {
              state.whenOrNull(
                confirmed: (collab) {
                  unawaited(
                    context.push('/collabs/confirmed/${collab.id}'),
                  );
                },
                declined: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Plan declined')),
                  );
                  context.pop();
                },
                error: (message) {
                  ErrorSnackbar.show(context, message);
                },
              );
            },
            builder: (context, state) {
              return state.when(
                loading: _buildSkeleton,
                loaded: (collab) => _buildContent(context, collab),
                confirming: () => _buildContent(context, null, isConfirming: true),
                confirmed: (_) => const SizedBox.shrink(),
                declined: () => const SizedBox.shrink(),
                error: (_) => _buildSkeleton(),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSkeleton() {
    return Skeletonizer(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(8),
            Skeleton.leaf(
              child: Container(
                height: 32,
                width: 40,
                decoration: BoxDecoration(
                  color: ColorTokens.inkSurface,
                  borderRadius: BorderRadius.circular(8),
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
            const Gap(24),
            Skeleton.leaf(
              child: Container(
                height: 120,
                decoration: BoxDecoration(
                  color: ColorTokens.inkSurface,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            const Gap(16),
            Skeleton.leaf(
              child: Container(
                height: 200,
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

  Widget _buildContent(
    BuildContext context,
    CollabModel? collab, {
    bool isConfirming = false,
  }) {
    // When confirming, we don't have a fresh collab — use the cached state
    final displayCollab = collab;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back button
                GestureDetector(
                  onTap: () => context.pop(),
                  child: const SizedBox(
                    width: 48,
                    height: 48,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Icon(
                        LucideIcons.arrowLeft,
                        size: 24,
                        color: ColorTokens.cloudWhite,
                      ),
                    ),
                  ),
                ),
                const Gap(24),
                // Header
                const Text(
                  'Plan Request',
                  style: TextStyle(
                    fontFamily: 'Syne',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: ColorTokens.cloudWhite,
                  ),
                ).animate().fadeIn(duration: 300.ms).slideY(
                      begin: 0.1,
                      duration: 300.ms,
                      curve: Curves.easeOut,
                    ),
                if (displayCollab != null) ...[
                  const Gap(4),
                  Text(
                    '${displayCollab.proposerName} wants to plan something with you',
                    style: const TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: ColorTokens.silver,
                    ),
                  ),
                ],
                const Gap(24),
                // Partner card
                if (displayCollab != null)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: ColorTokens.inkSurface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        // Overlapping avatars
                        SizedBox(
                          width: 60,
                          height: 40,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0,
                                child: UserAvatar(
                                  imageUrl: displayCollab.proposerPhotoUrl,
                                ),
                              ),
                              Positioned(
                                left: 20,
                                child: UserAvatar(
                                  imageUrl: displayCollab.recipientPhotoUrl,
                                  borderColor: ColorTokens.inkSurface,
                                  borderWidth: 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Gap(12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${displayCollab.proposerName} & ${displayCollab.recipientName}',
                                style: const TextStyle(
                                  fontFamily: 'DMSans',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: ColorTokens.cloudWhite,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const Gap(2),
                              const Text(
                                'Planned collab',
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
                        const CollabStatusBadge(
                          label: 'Pending',
                          color: ColorTokens.tangerine,
                        ),
                      ],
                    ),
                  ).animate().fadeIn(
                        duration: 300.ms,
                        delay: 100.ms,
                      ).slideY(
                        begin: 0.05,
                        duration: 300.ms,
                        delay: 100.ms,
                        curve: Curves.easeOut,
                      ),
                const Gap(16),
                // Detail card with vote rows
                if (displayCollab != null)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: ColorTokens.inkSurface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        // Where row
                        _VoteRow(
                          icon: LucideIcons.mapPin,
                          label: 'Where',
                          value: displayCollab.where,
                          isAccepted: _whereAccepted,
                          onAccept: () =>
                              setState(() => _whereAccepted = true),
                          onSuggest: () {
                            // Future: open suggest sheet
                          },
                        ),
                        const Divider(
                          color: ColorTokens.ink3,
                          height: 24,
                        ),
                        // When row
                        _VoteRow(
                          icon: LucideIcons.clock,
                          label: 'When',
                          value: displayCollab.when,
                          isAccepted: _whenAccepted,
                          onAccept: () =>
                              setState(() => _whenAccepted = true),
                          onSuggest: () {
                            // Future: open suggest sheet
                          },
                        ),
                        // Note (if exists)
                        if (displayCollab.note != null &&
                            displayCollab.note!.isNotEmpty) ...[
                          const Divider(
                            color: ColorTokens.ink3,
                            height: 24,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                LucideIcons.messageSquare,
                                size: 16,
                                color: ColorTokens.silver,
                              ),
                              const Gap(8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Note',
                                      style: TextStyle(
                                        fontFamily: 'DMSans',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: ColorTokens.silver,
                                      ),
                                    ),
                                    const Gap(4),
                                    Text(
                                      displayCollab.note!,
                                      style: const TextStyle(
                                        fontFamily: 'DMSans',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: ColorTokens.cloudWhite,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ).animate().fadeIn(
                        duration: 300.ms,
                        delay: 200.ms,
                      ).slideY(
                        begin: 0.05,
                        duration: 300.ms,
                        delay: 200.ms,
                        curve: Curves.easeOut,
                      ),
              ],
            ),
          ),
        ),
        // Bottom actions
        if (displayCollab != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: BrandGradientButton(
                    label: 'Confirm Plan',
                    isLoading: isConfirming,
                    onTap: (_whereAccepted && _whenAccepted)
                        ? () => context
                            .read<CollabDetailCubit>()
                            .confirm(widget.collabId)
                        : null,
                  ),
                ),
                const Gap(12),
                roam.OutlineButton(
                  label: "I can't make it",
                  onTap: () => context
                      .read<CollabDetailCubit>()
                      .decline(widget.collabId),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// A row showing a detail (Where/When) with vote buttons.
class _VoteRow extends StatelessWidget {
  const _VoteRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.isAccepted,
    required this.onAccept,
    required this.onSuggest,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool isAccepted;
  final VoidCallback onAccept;
  final VoidCallback onSuggest;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: ColorTokens.silver),
        const Gap(8),
        Expanded(
          child: Column(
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
              const Gap(4),
              Text(
                value,
                style: const TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: ColorTokens.cloudWhite,
                ),
              ),
              const Gap(8),
              Row(
                children: [
                  VoteButton(
                    label: 'Works \u2713',
                    isSelected: isAccepted,
                    onTap: onAccept,
                  ),
                  const Gap(8),
                  VoteButton(
                    label: 'Suggest different',
                    isMint: false,
                    onTap: onSuggest,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
