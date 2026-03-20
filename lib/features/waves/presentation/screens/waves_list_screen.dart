import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/core/services/auth_service.dart';
import 'package:roam/features/waves/data/models/wave_model.dart';
import 'package:roam/features/waves/logic/waves_bloc.dart';
import 'package:roam/features/waves/logic/waves_event.dart';
import 'package:roam/features/waves/logic/waves_state.dart';
import 'package:roam/features/waves/presentation/widgets/wave_card.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/skeleton_layouts/waves_list_skeleton.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/empty_state.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/section_header.dart';

/// Waves tab — incoming (mutual + received) and sent waves.
///
/// Displays two sections in a [CustomScrollView]:
/// - **Incoming**: mutual waves first, then received waves
/// - **Sent**: waves the current user has sent
class WavesListScreen extends StatelessWidget {
  const WavesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WavesBloc>(
      create: (_) {
        final bloc = getIt<WavesBloc>();
        final userId = getIt<AuthService>().currentUser?.uid;
        if (userId != null) {
          bloc.add(WavesEvent.started(userId));
        }
        return bloc;
      },
      child: const _WavesListView(),
    );
  }
}

class _WavesListView extends StatelessWidget {
  const _WavesListView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('waves_list_screen'),
      backgroundColor: ColorTokens.ink,
      body: SafeArea(
        child: BlocConsumer<WavesBloc, WavesState>(
          listener: (context, state) {
            if (state is WavesError) {
              ErrorSnackbar.show(
                context,
                state.message,
                onRetry: () => context
                    .read<WavesBloc>()
                    .add(const WavesEvent.refreshRequested()),
              );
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
                        'Waves',
                        style: TextStyle(
                          fontFamily: 'Syne',
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: ColorTokens.cloudWhite,
                        ),
                      ),
                      Gap(8),
                      Text('👋', style: TextStyle(fontSize: 28)),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Incoming and sent',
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
                    WavesInitial() || WavesLoading() =>
                      const WavesListSkeleton(),
                    WavesLoaded() => _buildLoadedContent(context, state),
                    WavesError() => const WavesListSkeleton(),
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadedContent(BuildContext context, WavesLoaded state) {
    final currentUserId = getIt<AuthService>().currentUser?.uid ?? '';

    // Incoming = mutual + received (non-mutual), sorted by createdAt desc
    final incoming = <WaveModel>[
      ...state.mutual,
      ...state.received.where((w) => !w.isMutual),
    ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    final sent = state.sent.where((w) => !w.isMutual).toList();

    // All empty — show empty state
    if (incoming.isEmpty && sent.isEmpty) {
      return const Center(
        child: EmptyState(
          icon: LucideIcons.handMetal,
          message: 'No waves yet.\nCheck in at a venue to start waving!',
        ),
      );
    }

    return CustomScrollView(
      slivers: [
        // Incoming section
        if (incoming.isNotEmpty) ...[
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SectionHeader(label: 'Incoming'),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(8)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.builder(
              itemCount: incoming.length,
              itemBuilder: (context, index) {
                final wave = incoming[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: WaveCard(
                    wave: wave,
                    currentUserId: currentUserId,
                    onTap: () => _handleWaveTap(context, wave),
                  ),
                )
                    .animate()
                    .fadeIn(
                      duration: 300.ms,
                      delay: Duration(milliseconds: 80 * index),
                    )
                    .slideX(
                      begin: 0.05,
                      duration: 300.ms,
                      delay: Duration(milliseconds: 80 * index),
                      curve: Curves.easeOut,
                    );
              },
            ),
          ),
          const SliverToBoxAdapter(child: Gap(16)),
        ],

        // Sent section
        if (sent.isNotEmpty) ...[
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SectionHeader(label: 'Sent'),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(8)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.builder(
              itemCount: sent.length,
              itemBuilder: (context, index) {
                final wave = sent[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: WaveCard(
                    wave: wave,
                    currentUserId: currentUserId,
                    onTap: () => _handleWaveTap(context, wave),
                  ),
                )
                    .animate()
                    .fadeIn(
                      duration: 300.ms,
                      delay: Duration(
                        milliseconds: 80 * (index + incoming.length),
                      ),
                    )
                    .slideX(
                      begin: 0.05,
                      duration: 300.ms,
                      delay: Duration(
                        milliseconds: 80 * (index + incoming.length),
                      ),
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

  void _handleWaveTap(BuildContext context, WaveModel wave) {
    if (wave.isMutual) {
      // Navigate to mutual wave celebration screen
      final otherName = wave.fromUserId ==
              (getIt<AuthService>().currentUser?.uid ?? '')
          ? wave.toUserName
          : wave.fromUserName;
      final otherPhoto = wave.fromUserId ==
              (getIt<AuthService>().currentUser?.uid ?? '')
          ? wave.toUserPhotoUrl
          : wave.fromUserPhotoUrl;
      unawaited(
        context.push(
          Uri(
            path: '/waves/mutual/${wave.id}',
            queryParameters: {
              'name': otherName,
              if (otherPhoto != null) 'photoUrl': otherPhoto,
            },
          ).toString(),
        ),
      );
    } else {
      // Navigate to venue detail
      unawaited(context.push('/discover/venue/${wave.venueId}'));
    }
  }
}
