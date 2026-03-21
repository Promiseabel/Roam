import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/core/services/auth_service.dart';
import 'package:roam/features/collabs/data/models/collab_model.dart';
import 'package:roam/features/collabs/logic/collabs_list_cubit.dart';
import 'package:roam/features/collabs/logic/collabs_list_state.dart';
import 'package:roam/features/collabs/presentation/widgets/collab_card.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/skeleton_layouts/collabs_list_skeleton.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/empty_state.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/section_header.dart';

/// Collabs tab — active, pending, and past collabs.
class CollabsListScreen extends StatelessWidget {
  const CollabsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CollabsListCubit>(
      create: (_) {
        final cubit = getIt<CollabsListCubit>();
        final userId = getIt<AuthService>().currentUser?.uid;
        if (userId != null) {
          cubit.start(userId);
        }
        return cubit;
      },
      child: const _CollabsListView(),
    );
  }
}

class _CollabsListView extends StatelessWidget {
  const _CollabsListView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('collabs_list_screen'),
      backgroundColor: ColorTokens.ink,
      body: SafeArea(
        child: BlocConsumer<CollabsListCubit, CollabsListState>(
          listener: (context, state) {
            if (state is CollabsListError) {
              ErrorSnackbar.show(context, state.message);
            }
          },
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Row(
                    children: [
                      Text(
                        'Collabs',
                        style: TextStyle(
                          fontFamily: 'Syne',
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: ColorTokens.cloudWhite,
                        ),
                      ),
                      Gap(8),
                      Text('\u{1F91D}', style: TextStyle(fontSize: 28)),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Your connections and plans',
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: ColorTokens.silver,
                    ),
                  ),
                ),
                const Gap(16),
                // Content
                Expanded(
                  child: switch (state) {
                    CollabsListInitial() ||
                    CollabsListLoading() =>
                      const CollabsListSkeleton(),
                    CollabsListLoaded() =>
                      _buildLoadedContent(context, state),
                    CollabsListError() => const CollabsListSkeleton(),
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadedContent(BuildContext context, CollabsListLoaded state) {
    final currentUserId = getIt<AuthService>().currentUser?.uid ?? '';

    // All empty — show empty state
    if (state.now.isEmpty &&
        state.planned.isEmpty &&
        state.recent.isEmpty &&
        state.past.isEmpty) {
      return const Center(
        child: EmptyState(
          icon: LucideIcons.users,
          message:
              'No collabs yet.\nWave at someone to start connecting!',
        ),
      );
    }

    var globalIndex = 0;

    return CustomScrollView(
      slivers: [
        // NOW section
        if (state.now.isNotEmpty) ...[
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SectionHeader(label: 'Now'),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(8)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.builder(
              itemCount: state.now.length,
              itemBuilder: (context, index) {
                final collab = state.now[index];
                final animIndex = globalIndex++;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: CollabCard(
                    collab: collab,
                    currentUserId: currentUserId,
                    section: CollabCardSection.now,
                    onTap: () =>
                        _handleCollabTap(context, collab, currentUserId),
                  ),
                )
                    .animate()
                    .fadeIn(
                      duration: 300.ms,
                      delay: Duration(milliseconds: 80 * animIndex),
                    )
                    .slideY(
                      begin: 0.05,
                      duration: 300.ms,
                      delay: Duration(milliseconds: 80 * animIndex),
                      curve: Curves.easeOut,
                    );
              },
            ),
          ),
          const SliverToBoxAdapter(child: Gap(16)),
        ],

        // PLANNED section
        if (state.planned.isNotEmpty) ...[
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SectionHeader(label: 'Planned'),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(8)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.builder(
              itemCount: state.planned.length,
              itemBuilder: (context, index) {
                final collab = state.planned[index];
                final animIndex = globalIndex++;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: CollabCard(
                    collab: collab,
                    currentUserId: currentUserId,
                    onTap: () =>
                        _handleCollabTap(context, collab, currentUserId),
                  ),
                )
                    .animate()
                    .fadeIn(
                      duration: 300.ms,
                      delay: Duration(milliseconds: 80 * animIndex),
                    )
                    .slideY(
                      begin: 0.05,
                      duration: 300.ms,
                      delay: Duration(milliseconds: 80 * animIndex),
                      curve: Curves.easeOut,
                    );
              },
            ),
          ),
          const SliverToBoxAdapter(child: Gap(16)),
        ],

        // RECENT section
        if (state.recent.isNotEmpty) ...[
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SectionHeader(label: 'Recent'),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(8)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.builder(
              itemCount: state.recent.length,
              itemBuilder: (context, index) {
                final collab = state.recent[index];
                final animIndex = globalIndex++;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: CollabCard(
                    collab: collab,
                    currentUserId: currentUserId,
                    section: CollabCardSection.recent,
                    onTap: () =>
                        _handleCollabTap(context, collab, currentUserId),
                  ),
                )
                    .animate()
                    .fadeIn(
                      duration: 300.ms,
                      delay: Duration(milliseconds: 80 * animIndex),
                    )
                    .slideY(
                      begin: 0.05,
                      duration: 300.ms,
                      delay: Duration(milliseconds: 80 * animIndex),
                      curve: Curves.easeOut,
                    );
              },
            ),
          ),
          const SliverToBoxAdapter(child: Gap(16)),
        ],

        // PAST section
        if (state.past.isNotEmpty) ...[
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SectionHeader(label: 'Past'),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(8)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.builder(
              itemCount: state.past.length,
              itemBuilder: (context, index) {
                final collab = state.past[index];
                final animIndex = globalIndex++;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: CollabCard(
                    collab: collab,
                    currentUserId: currentUserId,
                    section: CollabCardSection.past,
                    onTap: () =>
                        _handleCollabTap(context, collab, currentUserId),
                  ),
                )
                    .animate()
                    .fadeIn(
                      duration: 300.ms,
                      delay: Duration(milliseconds: 80 * animIndex),
                    )
                    .slideY(
                      begin: 0.05,
                      duration: 300.ms,
                      delay: Duration(milliseconds: 80 * animIndex),
                      curve: Curves.easeOut,
                    );
              },
            ),
          ),
        ],

        // Bottom padding
        const SliverToBoxAdapter(child: Gap(32)),
      ],
    );
  }

  void _handleCollabTap(
    BuildContext context,
    CollabModel collab,
    String currentUserId,
  ) {
    if (collab.isChatEnabled) {
      // Active / confirmed — open chat
      unawaited(context.push('/collabs/${collab.id}/chat'));
    } else if (collab.isPending) {
      // Pending incoming — open incoming screen
      if (collab.recipientId == currentUserId) {
        unawaited(context.push('/collabs/incoming/${collab.id}'));
      } else {
        // Current user proposed — show chat (read-only pending state)
        unawaited(context.push('/collabs/${collab.id}/chat'));
      }
    } else if (collab.isChatReadOnly) {
      // Inactive / completed — read-only chat
      unawaited(context.push('/collabs/${collab.id}/chat'));
    }
  }
}
