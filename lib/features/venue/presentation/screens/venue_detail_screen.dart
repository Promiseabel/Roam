import 'dart:async' show unawaited;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/core/enums/vibe_type.dart';
import 'package:roam/core/services/auth_service.dart';
import 'package:roam/features/check_in/logic/check_in_cubit.dart';
import 'package:roam/features/check_in/logic/check_in_state.dart';
import 'package:roam/features/check_in/presentation/widgets/check_in_button.dart';
import 'package:roam/features/venue/logic/venue_bloc.dart';
import 'package:roam/features/venue/logic/venue_event.dart';
import 'package:roam/features/venue/logic/venue_state.dart';
import 'package:roam/features/venue/logic/vibe_picker_cubit.dart';
import 'package:roam/features/venue/presentation/widgets/event_banner_card.dart';
import 'package:roam/features/venue/presentation/widgets/people_list.dart';
import 'package:roam/features/venue/presentation/widgets/proximity_badge.dart';
import 'package:roam/features/venue/presentation/widgets/venue_hero_image.dart';
import 'package:roam/features/waves/logic/wave_action_cubit.dart';
import 'package:roam/features/waves/logic/wave_action_state.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/skeleton_layouts/venue_detail_skeleton.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/empty_state.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/section_header.dart';
import 'package:roam/shared/widgets/vibe_chip.dart';

/// Venue detail — hero image, vibe picker, people list, wave buttons.
class VenueDetailScreen extends StatelessWidget {
  const VenueDetailScreen({required this.venueId, super.key});

  final String venueId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<VenueBloc>(
          create: (_) =>
              getIt<VenueBloc>()..add(VenueEvent.started(venueId)),
        ),
        BlocProvider<VibePickerCubit>(
          create: (_) => getIt<VibePickerCubit>(),
        ),
        BlocProvider<CheckInCubit>(
          create: (_) {
            final cubit = getIt<CheckInCubit>();
            final userId = getIt<AuthService>().currentUser?.uid;
            if (userId != null) {
              unawaited(cubit.loadActiveCheckIn(userId));
            }
            return cubit;
          },
        ),
        BlocProvider<WaveActionCubit>(
          create: (_) => getIt<WaveActionCubit>(),
        ),
      ],
      child: const _VenueDetailView(),
    );
  }
}

class _VenueDetailView extends StatelessWidget {
  const _VenueDetailView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('venue_detail_screen'),
      body: MultiBlocListener(
        listeners: [
          BlocListener<VenueBloc, VenueState>(
            listener: (context, state) {
              if (state is VenueError) {
                ErrorSnackbar.show(
                  context,
                  state.message,
                  onRetry: () => context
                      .read<VenueBloc>()
                      .add(const VenueEvent.refreshRequested()),
                );
              }
            },
          ),
          BlocListener<WaveActionCubit, WaveActionState>(
            listener: (context, waveState) {
              if (waveState is WaveActionSent) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Wave sent!'),
                    backgroundColor: ColorTokens.jade,
                    duration: Duration(seconds: 2),
                  ),
                );
              } else if (waveState is WaveActionError) {
                ErrorSnackbar.show(context, waveState.message);
              }
            },
          ),
        ],
        child: BlocBuilder<VenueBloc, VenueState>(
          builder: (context, state) {
            return switch (state) {
              VenueInitial() || VenueLoading() => const VenueDetailSkeleton(),
              VenueLoaded() => _buildLoadedContent(context, state),
              VenueError() => const VenueDetailSkeleton(),
            };
          },
        ),
      ),
    );
  }

  Widget _buildLoadedContent(BuildContext context, VenueLoaded state) {
    final venue = state.venue;
    final checkIns = state.activeCheckIns;
    final activeEvents = state.activeEvents;

    return CustomScrollView(
      slivers: [
        // Hero SliverAppBar
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          backgroundColor: ColorTokens.ink,
          leading: Padding(
            padding: const EdgeInsets.all(4),
            child: Semantics(
              button: true,
              label: 'Go back',
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: ColorTokens.ink.withValues(alpha: 0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        LucideIcons.arrowLeft,
                        size: 20,
                        color: ColorTokens.cloudWhite,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: BlocBuilder<CheckInCubit, CheckInState>(
                builder: (context, checkInState) {
                  final isCheckedIn = checkInState is CheckInCheckedIn &&
                      checkInState.checkIn.venueId == venue.placeId;
                  return ProximityBadge(isCheckedIn: isCheckedIn);
                },
              ),
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: VenueHeroImage(photoUrl: venue.photoReference),
          ),
        ),

        // Body content
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(16),
                // Venue name
                Text(
                  venue.name,
                  style: const TextStyle(
                    fontFamily: 'Syne',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: ColorTokens.cloudWhite,
                  ),
                ).animate().fadeIn(duration: 300.ms).slideY(
                      begin: 0.05,
                      curve: Curves.easeOut,
                    ),
                const Gap(4),
                // Address / status row
                Text(
                  venue.address,
                  style: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ColorTokens.silver,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                // Check-in button (when not already checked in at this venue)
                BlocBuilder<CheckInCubit, CheckInState>(
                  builder: (context, checkInState) {
                    final isCheckedInHere = checkInState is CheckInCheckedIn &&
                        checkInState.checkIn.venueId == venue.placeId;
                    if (isCheckedInHere) return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: CheckInButton(
                        venueId: venue.placeId,
                        isWithinProximity: true,
                        onCheckInTap: () {
                          unawaited(
                            context
                                .read<CheckInCubit>()
                                .initiateCheckIn(venue),
                          );
                        },
                      ),
                    );
                  },
                ),

                // Event banner
                if (activeEvents.isNotEmpty) ...[
                  const Gap(16),
                  EventBannerCard(
                    eventName: (activeEvents.first as dynamic).toString(),
                    onJoinTap: () {
                      // Placeholder — will be wired to event join flow.
                    },
                  ).animate().fadeIn(duration: 300.ms, delay: 100.ms).slideY(
                        begin: 0.05,
                        curve: Curves.easeOut,
                      ),
                ],

                // Vibe picker section (only visible when checked in at this venue)
                BlocBuilder<CheckInCubit, CheckInState>(
                  builder: (context, checkInState) {
                    if (checkInState is! CheckInCheckedIn ||
                        checkInState.checkIn.venueId != venue.placeId) {
                      return const SizedBox.shrink();
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Gap(24),
                        const SectionHeader(label: 'Your vibe right now'),
                        const Gap(12),
                        _buildVibePicker(
                          context,
                          checkInId: checkInState.checkIn.id,
                        ),
                      ],
                    );
                  },
                ),

                // People section
                const Gap(24),
                SectionHeader(
                  label:
                      '${checkIns.length} ${checkIns.length == 1 ? 'person' : 'people'} here',
                ),
                const Gap(12),
                if (checkIns.isEmpty)
                  const EmptyState(
                    icon: LucideIcons.users,
                    message: 'No one here yet. Check in to be the first!',
                  )
                else
                  BlocBuilder<CheckInCubit, CheckInState>(
                    builder: (context, checkInState) {
                      final currentUserId =
                          getIt<AuthService>().currentUser?.uid;
                      // Filter out the current user from the people list.
                      final otherCheckIns = checkIns
                          .where((c) => c.userId != currentUserId)
                          .toList();
                      final myCheckIn =
                          checkInState is CheckInCheckedIn &&
                                  checkInState.checkIn.venueId == venue.placeId
                              ? checkInState.checkIn
                              : null;
                      return PeopleList(
                        checkIns: otherCheckIns,
                        onWaveTap: myCheckIn != null
                            ? (checkIn) {
                                unawaited(
                                  context
                                      .read<WaveActionCubit>()
                                      .sendWave(
                                        fromUserId: myCheckIn.userId,
                                        toUserId: checkIn.userId,
                                        venueId: venue.placeId,
                                        fromUserName: myCheckIn.userName,
                                        toUserName: checkIn.userName,
                                        venueName: venue.name,
                                        fromUserPhotoUrl:
                                            myCheckIn.userPhotoUrl,
                                        toUserPhotoUrl: checkIn.userPhotoUrl,
                                      ),
                                );
                              }
                            : null,
                      );
                    },
                  ),
                const Gap(32),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVibePicker(BuildContext context, {required String checkInId}) {
    return BlocBuilder<VibePickerCubit, VibeType?>(
      builder: (context, selectedVibe) {
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: VibeType.venueVibes.asMap().entries.map((entry) {
            final index = entry.key;
            final vibe = entry.value;
            final isSelected = selectedVibe == vibe;
            return VibeChip(
              key: ValueKey('vibe_${vibe.name}'),
              vibe: vibe,
              isSelected: isSelected,
              onTap: () {
                unawaited(
                  context.read<VibePickerCubit>().selectVibe(
                        vibe,
                        checkInId: checkInId,
                      ),
                );
              },
            )
                .animate()
                .fadeIn(
                  duration: 300.ms,
                  delay: Duration(milliseconds: 50 * index),
                )
                .slideX(
                  begin: 0.05,
                  duration: 300.ms,
                  delay: Duration(milliseconds: 50 * index),
                  curve: Curves.easeOut,
                );
          }).toList(),
        );
      },
    );
  }
}
