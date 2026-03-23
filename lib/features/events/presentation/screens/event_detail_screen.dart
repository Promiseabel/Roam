import 'dart:async' show unawaited;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/core/services/auth_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/events/data/models/event_model.dart';
import 'package:roam/features/events/data/repositories/event_repository.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/empty_state.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/section_header.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Event detail — event info, attendees, join/leave.
class EventDetailScreen extends StatefulWidget {
  const EventDetailScreen({required this.eventId, super.key});

  final String eventId;

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  EventModel? _event;
  bool _isLoading = true;
  String? _error;
  bool _isJoining = false;

  @override
  void initState() {
    super.initState();
    unawaited(_loadEvent());
  }

  Future<void> _loadEvent() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final event =
          await getIt<EventRepository>().getEventById(widget.eventId);
      if (mounted) {
        setState(() {
          _event = event;
          _isLoading = false;
        });
      }
    } on Exception catch (e) {
      AppLogger.error('Failed to load event: $e', tag: 'EventDetail');
      if (mounted) {
        setState(() {
          _error = 'Could not load event details.';
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _toggleJoin() async {
    final event = _event;
    if (event == null || _isJoining) return;

    final userId = getIt<AuthService>().currentUser?.uid;
    if (userId == null) return;

    unawaited(HapticFeedback.lightImpact());
    setState(() => _isJoining = true);

    try {
      final repo = getIt<EventRepository>();
      if (event.attendeeIds.contains(userId)) {
        await repo.leaveEvent(event.id, userId);
      } else {
        await repo.joinEvent(event.id, userId);
      }
      await _loadEvent();
    } on Exception catch (e) {
      if (mounted) {
        ErrorSnackbar.show(context, 'Failed: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isJoining = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('event_detail_screen'),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) return _buildSkeleton();
    if (_error != null) return _buildError();
    if (_event == null) {
      return const EmptyState(
        icon: LucideIcons.calendarOff,
        message: 'Event not found.',
      );
    }
    return _buildLoaded(_event!);
  }

  Widget _buildSkeleton() {
    return Skeletonizer(
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 160,
            pinned: true,
            backgroundColor: ColorTokens.ink,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(color: ColorTokens.inkSurface),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Skeleton.leaf(
                    child: Container(
                      height: 28,
                      width: 200,
                      decoration: BoxDecoration(
                        color: ColorTokens.ink3,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const Gap(12),
                  Skeleton.leaf(
                    child: Container(
                      height: 16,
                      width: 140,
                      decoration: BoxDecoration(
                        color: ColorTokens.ink3,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const Gap(24),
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
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError() {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: ColorTokens.ink,
          leading: _buildBackButton(),
          title: const Text(
            'Event',
            style: TextStyle(
              fontFamily: 'Syne',
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: ColorTokens.cloudWhite,
            ),
          ),
        ),
        SliverFillRemaining(
          child: EmptyState(
            icon: LucideIcons.alertTriangle,
            message: _error ?? 'Something went wrong.',
            buttonLabel: 'Retry',
            onButtonTap: _loadEvent,
          ),
        ),
      ],
    );
  }

  Widget _buildLoaded(EventModel event) {
    final userId = getIt<AuthService>().currentUser?.uid;
    final hasJoined = userId != null && event.attendeeIds.contains(userId);
    final isCreator = userId == event.creatorId;
    final timeRemaining = event.timeRemaining;

    return CustomScrollView(
      slivers: [
        // Hero AppBar
        SliverAppBar(
          expandedHeight: 160,
          pinned: true,
          backgroundColor: ColorTokens.ink,
          leading: _buildBackButton(),
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    ColorTokens.hotPink.withValues(alpha: 0.3),
                    ColorTokens.ink,
                  ],
                ),
              ),
              child: Center(
                child: Icon(
                  _iconForVibe(event.vibe),
                  size: 56,
                  color: ColorTokens.hotPink.withValues(alpha: 0.6),
                ),
              ),
            ),
          ),
        ),

        // Content
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(16),

                // Event name
                Text(
                  event.name,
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

                const Gap(8),

                // Creator + vibe row
                Row(
                  children: [
                    const Icon(
                      LucideIcons.user,
                      size: 14,
                      color: ColorTokens.silver,
                    ),
                    const Gap(4),
                    Text(
                      'by ${event.creatorName}',
                      style: const TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: ColorTokens.silver,
                      ),
                    ),
                    const Gap(16),
                    Icon(
                      _iconForVibe(event.vibe),
                      size: 14,
                      color: ColorTokens.hotPink,
                    ),
                    const Gap(4),
                    Text(
                      event.vibe,
                      style: const TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: ColorTokens.hotPink,
                      ),
                    ),
                  ],
                ).animate().fadeIn(duration: 300.ms, delay: 50.ms),

                // Venue name if available
                if (event.venueName != null) ...[
                  const Gap(8),
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.mapPin,
                        size: 14,
                        color: ColorTokens.silver,
                      ),
                      const Gap(4),
                      Expanded(
                        child: Text(
                          event.venueName!,
                          style: const TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: ColorTokens.silver,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],

                const Gap(16),

                // Status chips row
                Row(
                  children: [
                    _StatusChip(
                      icon: LucideIcons.users,
                      label:
                          '${event.attendeeCount} ${event.attendeeCount == 1 ? 'person' : 'people'}',
                    ),
                    const Gap(8),
                    _StatusChip(
                      icon: LucideIcons.clock,
                      label: _formatDuration(timeRemaining),
                      color: timeRemaining.inMinutes < 15
                          ? ColorTokens.hotPink
                          : null,
                    ),
                    const Gap(8),
                    _StatusChip(
                      icon: event.visibility == 'public'
                          ? LucideIcons.globe
                          : LucideIcons.lock,
                      label: event.visibility == 'public'
                          ? 'Public'
                          : 'Vibe Only',
                    ),
                  ],
                ).animate().fadeIn(duration: 300.ms, delay: 100.ms),

                // Description
                if (event.description != null &&
                    event.description!.isNotEmpty) ...[
                  const Gap(24),
                  const SectionHeader(label: 'About'),
                  const Gap(8),
                  Text(
                    event.description!,
                    style: const TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: ColorTokens.cloudWhite,
                      height: 1.5,
                    ),
                  ),
                ],

                const Gap(24),

                // Join / Leave button
                if (!isCreator && event.isActive)
                  SizedBox(
                    width: double.infinity,
                    child: _JoinButton(
                      hasJoined: hasJoined,
                      isLoading: _isJoining,
                      isFull: event.isFull && !hasJoined,
                      onTap: _toggleJoin,
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 300.ms, delay: 150.ms)
                      .slideY(begin: 0.05, curve: Curves.easeOut),

                if (isCreator)
                  Container(
                    width: double.infinity,
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      border:
                          Border.all(color: ColorTokens.jade, width: 1.5),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          LucideIcons.sparkles,
                          size: 18,
                          color: ColorTokens.jade,
                        ),
                        Gap(8),
                        Text(
                          'Your event',
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: ColorTokens.jade,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 300.ms, delay: 150.ms),

                if (!event.isActive)
                  Container(
                    width: double.infinity,
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: ColorTokens.ink3,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          LucideIcons.clock,
                          size: 16,
                          color: ColorTokens.silver.withValues(alpha: 0.5),
                        ),
                        const Gap(8),
                        Text(
                          event.isExpired ? 'Event ended' : 'Event cancelled',
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color:
                                ColorTokens.silver.withValues(alpha: 0.5),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 300.ms, delay: 150.ms),

                const Gap(32),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBackButton() {
    return Padding(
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
    );
  }

  IconData _iconForVibe(String vibe) {
    return switch (vibe.toLowerCase()) {
      'social' => LucideIcons.messageCircle,
      'chill' => LucideIcons.coffee,
      'active' => LucideIcons.zap,
      'music' => LucideIcons.music,
      'study' => LucideIcons.bookOpen,
      _ => LucideIcons.sparkles,
    };
  }

  String _formatDuration(Duration remaining) {
    if (remaining == Duration.zero) return 'Ended';
    if (remaining.inHours > 0) {
      return '${remaining.inHours}h ${remaining.inMinutes.remainder(60)}m left';
    }
    return '${remaining.inMinutes}m left';
  }
}

/// A small status chip with icon and label.
class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.icon,
    required this.label,
    this.color,
  });

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final chipColor = color ?? ColorTokens.silver;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: ColorTokens.ink3,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: chipColor),
          const Gap(4),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: chipColor,
            ),
          ),
        ],
      ),
    );
  }
}

/// Join / Leave button for events.
class _JoinButton extends StatelessWidget {
  const _JoinButton({
    required this.hasJoined,
    required this.isLoading,
    required this.isFull,
    required this.onTap,
  });

  final bool hasJoined;
  final bool isLoading;
  final bool isFull;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (isFull) {
      return Container(
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: ColorTokens.ink3,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.userX,
              size: 16,
              color: ColorTokens.silver.withValues(alpha: 0.5),
            ),
            const Gap(8),
            Text(
              'Event is full',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ColorTokens.silver.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      );
    }

    if (hasJoined) {
      return Semantics(
        button: true,
        label: 'Leave this event',
        child: GestureDetector(
          onTap: isLoading ? null : onTap,
          child: Container(
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: ColorTokens.hotPink, width: 1.5),
              color: ColorTokens.hotPink.withValues(alpha: 0.1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isLoading)
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: ColorTokens.hotPink,
                    ),
                  )
                else ...[
                  const Icon(
                    LucideIcons.logOut,
                    size: 16,
                    color: ColorTokens.hotPink,
                  ),
                  const Gap(8),
                  const Text(
                    'Leave event',
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: ColorTokens.hotPink,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    }

    return Semantics(
      button: true,
      label: 'Join this event',
      child: GestureDetector(
        onTap: isLoading ? null : onTap,
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: ColorTokens.hotPink,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isLoading)
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: ColorTokens.cloudWhite,
                  ),
                )
              else ...[
                const Icon(
                  LucideIcons.userPlus,
                  size: 16,
                  color: ColorTokens.cloudWhite,
                ),
                const Gap(8),
                const Text(
                  'Join this event',
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: ColorTokens.cloudWhite,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
