import 'dart:async' show unawaited;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:roam/core/services/auth_service.dart';
import 'package:roam/features/check_in/logic/check_in_cubit.dart';
import 'package:roam/features/check_in/logic/check_in_state.dart';
import 'package:roam/features/check_in/presentation/widgets/check_in_button.dart';
import 'package:roam/features/discover/data/models/venue_model.dart';
import 'package:roam/features/venue/logic/venue_bloc.dart';
import 'package:roam/features/venue/logic/venue_event.dart';
import 'package:roam/features/venue/logic/venue_state.dart';
import 'package:roam/features/venue/presentation/widgets/event_banner_card.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// A draggable bottom sheet previewing a venue from the Discover map.
///
/// Wraps [VenueBloc] and [CheckInCubit] providers.
/// Shows venue photo, name, people count, optional event banner, and a
/// contextual check-in CTA.
class VenuePreviewSheet extends StatelessWidget {
  const VenuePreviewSheet({
    required this.venueId,
    super.key,
  });

  final String venueId;

  /// Shows the venue preview as a modal bottom sheet.
  static Future<void> show(BuildContext context, String venueId) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => VenuePreviewSheet(venueId: venueId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<VenueBloc>(
          create: (_) => getIt<VenueBloc>()..add(VenueEvent.started(venueId)),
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
      ],
      child: _VenuePreviewContent(venueId: venueId),
    );
  }
}

class _VenuePreviewContent extends StatelessWidget {
  const _VenuePreviewContent({required this.venueId});

  final String venueId;

  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckInCubit, CheckInState>(
      listener: (context, checkInState) {
        // On successful check-in, close the sheet and navigate to venue detail.
        if (checkInState is CheckInCheckedIn) {
          Navigator.of(context).pop();
          unawaited(context.push('/discover/venue/$venueId'));
        }
        // On check-in error, show snackbar.
        if (checkInState is CheckInError) {
          ErrorSnackbar.show(context, checkInState.message);
        }
      },
      child: DraggableScrollableSheet(
        key: const ValueKey('venue_preview_sheet'),
        initialChildSize: 0.42,
        minChildSize: 0.35,
        maxChildSize: 0.5,
        builder: (context, scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: ColorTokens.inkSurface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: BlocBuilder<VenueBloc, VenueState>(
              builder: (context, state) {
                return switch (state) {
                  VenueInitial() || VenueLoading() =>
                    _buildSkeleton(scrollController),
                  VenueLoaded(:final venue, :final activeCheckIns,
                    :final activeEvents) =>
                    _buildContent(
                      context,
                      scrollController,
                      venue: venue,
                      checkInCount: activeCheckIns.length,
                      activeEvents: activeEvents,
                    ),
                  VenueError(:final message) =>
                    _buildError(scrollController, message),
                };
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildSkeleton(ScrollController scrollController) {
    return Skeletonizer(
      child: ListView(
        controller: scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const Gap(12),
          _dragHandle(),
          const Gap(16),
          Row(
            children: [
              Skeleton.leaf(
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: ColorTokens.ink3,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const Gap(12),
              Expanded(
                child: Skeleton.leaf(
                  child: Container(
                    height: 20,
                    decoration: BoxDecoration(
                      color: ColorTokens.ink3,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const Gap(16),
          Skeleton.leaf(
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                color: ColorTokens.ink3,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    ScrollController scrollController, {
    required VenueModel venue,
    required int checkInCount,
    required List<dynamic> activeEvents,
  }) {
    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        const Gap(12),
        _dragHandle(),
        const Gap(16),
        // Header row: photo + name + close button
        Row(
          children: [
            _venuePhoto(venue.photoReference),
            const Gap(12),
            Expanded(
              child: Text(
                venue.name,
                style: const TextStyle(
                  fontFamily: 'Syne',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: ColorTokens.cloudWhite,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Gap(8),
            Semantics(
              button: true,
              label: 'Close venue preview',
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const SizedBox(
                  width: 48,
                  height: 48,
                  child: Center(
                    child: Icon(
                      LucideIcons.x,
                      size: 20,
                      color: ColorTokens.silver,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const Gap(12),
        // Status row
        Row(
          children: [
            const Icon(LucideIcons.users, size: 14, color: ColorTokens.silver),
            const Gap(4),
            Text(
              '$checkInCount ${checkInCount == 1 ? 'person' : 'people'} here',
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: ColorTokens.silver,
              ),
            ),
          ],
        ),
        // Event banner
        if (activeEvents.isNotEmpty) ...[
          const Gap(16),
          EventBannerCard(
            eventName: (activeEvents.first as dynamic).toString(),
            onJoinTap: () {
              // Placeholder — will be wired to event join flow.
            },
          ),
        ],
        const Gap(24),
        // Check-in CTA — contextual based on CheckInCubit state
        SizedBox(
          width: double.infinity,
          child: CheckInButton(
            venueId: venue.placeId,
            isWithinProximity: true, // Simplified for preview; full proximity in detail
            onCheckInTap: () {
              unawaited(
                context.read<CheckInCubit>().initiateCheckIn(venue),
              );
            },
          ),
        ),
        const Gap(16),
      ],
    );
  }

  Widget _buildError(ScrollController scrollController, String message) {
    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        const Gap(12),
        _dragHandle(),
        const Gap(32),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                LucideIcons.alertTriangle,
                size: 32,
                color: ColorTokens.hotPink,
              ),
              const Gap(12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 14,
                  color: ColorTokens.silver,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _dragHandle() {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: ColorTokens.silver.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _venuePhoto(String? photoReference) {
    if (photoReference == null || photoReference.isEmpty) {
      return const CircleAvatar(
        radius: 24,
        backgroundColor: ColorTokens.ink3,
        child: Icon(LucideIcons.mapPin, size: 20, color: ColorTokens.silver),
      );
    }

    return CachedNetworkImage(
      imageUrl: photoReference,
      imageBuilder: (_, imageProvider) => CircleAvatar(
        radius: 24,
        backgroundImage: imageProvider,
        backgroundColor: ColorTokens.ink3,
      ),
      placeholder: (_, __) => const CircleAvatar(
        radius: 24,
        backgroundColor: ColorTokens.ink3,
        child: Icon(LucideIcons.mapPin, size: 20, color: ColorTokens.silver),
      ),
      errorWidget: (_, __, ___) => const CircleAvatar(
        radius: 24,
        backgroundColor: ColorTokens.ink3,
        child: Icon(LucideIcons.mapPin, size: 20, color: ColorTokens.silver),
      ),
    );
  }
}
