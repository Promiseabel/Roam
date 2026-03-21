import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:get_it/get_it.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/features/events/data/models/event_create_params.dart';
import 'package:roam/features/events/logic/event_create_cubit.dart';
import 'package:roam/features/events/logic/event_create_state.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/brand_gradient_button.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/section_header.dart';

/// Bottom sheet for creating a new event.
///
/// Opened from the FAB on the Discover screen.
/// Per TSD Section 3.4.
class EventCreateSheet extends StatefulWidget {
  const EventCreateSheet({
    required this.currentUser,
    this.venueId,
    this.venueName,
    super.key,
  });

  final UserModel currentUser;
  final String? venueId;
  final String? venueName;

  /// Show the event creation sheet as a modal bottom sheet.
  static Future<void> show(
    BuildContext context, {
    required UserModel currentUser,
    String? venueId,
    String? venueName,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => EventCreateSheet(
        currentUser: currentUser,
        venueId: venueId,
        venueName: venueName,
      ),
    );
  }

  @override
  State<EventCreateSheet> createState() => _EventCreateSheetState();
}

class _EventCreateSheetState extends State<EventCreateSheet> {
  final _nameController = TextEditingController();

  String? _selectedVibe;
  int _selectedDuration = 60;
  bool _isAtVenue = true;
  double _radius = 100;
  String _visibility = 'public';

  static const _eventVibes = ['Social', 'Chill', 'Active', 'Music', 'Study'];
  static const _durations = [30, 60, 120, 240];

  bool get _isFormValid =>
      _nameController.text.trim().isNotEmpty && _selectedVibe != null;

  IconData _iconForEventVibe(String vibe) {
    return switch (vibe) {
      'Social' => LucideIcons.messageCircle,
      'Chill' => LucideIcons.coffee,
      'Active' => LucideIcons.zap,
      'Music' => LucideIcons.music,
      'Study' => LucideIcons.bookOpen,
      _ => LucideIcons.sparkles,
    };
  }

  String _durationLabel(int minutes) {
    return switch (minutes) {
      30 => '30m',
      60 => '1h',
      120 => '2h',
      240 => '4h',
      _ => '${minutes}m',
    };
  }

  void _onSubmit(EventCreateCubit cubit) {
    if (!_isFormValid) return;

    final params = EventCreateParams(
      name: _nameController.text.trim(),
      vibe: _selectedVibe!.toLowerCase(),
      durationMinutes: _selectedDuration,
      venueId: _isAtVenue ? widget.venueId : null,
      venueName: _isAtVenue ? widget.venueName : null,
      radius: _isAtVenue ? 500 : _radius,
      visibility: _visibility,
    );

    unawaited(
      cubit.createEvent(
        params: params,
        currentUser: widget.currentUser,
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<EventCreateCubit>(),
      child: BlocConsumer<EventCreateCubit, EventCreateState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            submitting: () {},
            success: (event) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    backgroundColor: ColorTokens.jade,
                    content: Text(
                      'Event "${event.name}" created!',
                      style: const TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: ColorTokens.cloudWhite,
                      ),
                    ),
                  ),
                );
            },
            error: (message) {
              ErrorSnackbar.show(context, message);
            },
          );
        },
        builder: (context, state) {
          final isSubmitting = state is EventCreateSubmitting;

          return DraggableScrollableSheet(
            maxChildSize: 0.92,
            initialChildSize: 0.92,
            minChildSize: 0.5,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: ColorTokens.inkSurface,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                  children: [
                    // Drag handle
                    Center(
                      child: Container(
                        margin: const EdgeInsets.only(top: 12, bottom: 16),
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: ColorTokens.silver.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),

                    // Header
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Create an Event',
                                style: TextStyle(
                                  fontFamily: 'Syne',
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: ColorTokens.cloudWhite,
                                ),
                              ),
                              const Gap(4),
                              Text(
                                'Drop a pin others can join',
                                style: TextStyle(
                                  fontFamily: 'DMSans',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: ColorTokens.silver
                                      .withValues(alpha: 0.8),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 44,
                          height: 44,
                          child: IconButton(
                            key: const ValueKey('event_create_close'),
                            icon: const Icon(
                              LucideIcons.x,
                              size: 20,
                              color: ColorTokens.silver,
                            ),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ],
                    ).animate().fadeIn(duration: 200.ms).slideY(
                          begin: 0.03,
                          duration: 200.ms,
                        ),

                    const Gap(24),

                    // Event name
                    const SectionHeader(label: 'Event Name')
                        .animate()
                        .fadeIn(
                          duration: 200.ms,
                          delay: 40.ms,
                        )
                        .slideY(begin: 0.03, duration: 200.ms, delay: 40.ms),
                    const Gap(8),
                    TextField(
                      key: const ValueKey('event_name_field'),
                      controller: _nameController,
                      enabled: !isSubmitting,
                      maxLength: 32,
                      style: const TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 16,
                        color: ColorTokens.cloudWhite,
                      ),
                      decoration: InputDecoration(
                        hintText: 'e.g. Rooftop hang',
                        hintStyle: TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 16,
                          color: ColorTokens.silver.withValues(alpha: 0.5),
                        ),
                        counterStyle: const TextStyle(
                          fontFamily: 'SpaceMono',
                          fontSize: 11,
                          color: ColorTokens.silver,
                        ),
                        filled: true,
                        fillColor: ColorTokens.ink3,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: ColorTokens.silver.withValues(alpha: 0.3),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: ColorTokens.silver.withValues(alpha: 0.3),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: ColorTokens.tangerine,
                            width: 1.5,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                      ),
                      onChanged: (_) => setState(() {}),
                    ).animate().fadeIn(
                          duration: 200.ms,
                          delay: 40.ms,
                        ).slideY(begin: 0.03, duration: 200.ms, delay: 40.ms),

                    const Gap(16),

                    // Vibe
                    const SectionHeader(label: 'Vibe')
                        .animate()
                        .fadeIn(duration: 200.ms, delay: 80.ms)
                        .slideY(begin: 0.03, duration: 200.ms, delay: 80.ms),
                    const Gap(8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _eventVibes.map((vibe) {
                        final isSelected = _selectedVibe == vibe;
                        return _EventVibeChip(
                          label: vibe,
                          icon: _iconForEventVibe(vibe),
                          isSelected: isSelected,
                          enabled: !isSubmitting,
                          onTap: () {
                            unawaited(HapticFeedback.selectionClick());
                            setState(() => _selectedVibe = vibe);
                          },
                        );
                      }).toList(),
                    ).animate().fadeIn(
                          duration: 200.ms,
                          delay: 80.ms,
                        ).slideY(begin: 0.03, duration: 200.ms, delay: 80.ms),

                    const Gap(16),

                    // Duration
                    const SectionHeader(label: 'Duration')
                        .animate()
                        .fadeIn(duration: 200.ms, delay: 120.ms)
                        .slideY(
                          begin: 0.03,
                          duration: 200.ms,
                          delay: 120.ms,
                        ),
                    const Gap(8),
                    Row(
                      children: _durations.map((duration) {
                        final isSelected = _selectedDuration == duration;
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: duration != _durations.last ? 8 : 0,
                            ),
                            child: _DurationChip(
                              label: _durationLabel(duration),
                              isSelected: isSelected,
                              enabled: !isSubmitting,
                              onTap: () {
                                unawaited(HapticFeedback.selectionClick());
                                setState(() => _selectedDuration = duration);
                              },
                            ),
                          ),
                        );
                      }).toList(),
                    ).animate().fadeIn(
                          duration: 200.ms,
                          delay: 120.ms,
                        ).slideY(
                          begin: 0.03,
                          duration: 200.ms,
                          delay: 120.ms,
                        ),

                    const Gap(16),

                    // At a venue?
                    const SectionHeader(label: 'At a Venue?')
                        .animate()
                        .fadeIn(duration: 200.ms, delay: 160.ms)
                        .slideY(
                          begin: 0.03,
                          duration: 200.ms,
                          delay: 160.ms,
                        ),
                    const Gap(8),
                    Row(
                      children: [
                        Expanded(
                          child: _SelectableButton(
                            label: 'Yes, at a venue',
                            isSelected: _isAtVenue,
                            enabled: !isSubmitting,
                            onTap: () =>
                                setState(() => _isAtVenue = true),
                          ),
                        ),
                        const Gap(8),
                        Expanded(
                          child: _SelectableButton(
                            label: 'No, open location',
                            isSelected: !_isAtVenue,
                            enabled: !isSubmitting,
                            onTap: () =>
                                setState(() => _isAtVenue = false),
                          ),
                        ),
                      ],
                    ).animate().fadeIn(
                          duration: 200.ms,
                          delay: 160.ms,
                        ).slideY(
                          begin: 0.03,
                          duration: 200.ms,
                          delay: 160.ms,
                        ),

                    if (_isAtVenue) ...[
                      const Gap(12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: ColorTokens.jade.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: ColorTokens.jade.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              LucideIcons.info,
                              size: 16,
                              color: ColorTokens.jade.withValues(alpha: 0.8),
                            ),
                            const Gap(8),
                            Expanded(
                              child: Text(
                                'Radius inherited from venue footprint '
                                'via Google Places',
                                style: TextStyle(
                                  fontFamily: 'DMSans',
                                  fontSize: 13,
                                  color: ColorTokens.jade
                                      .withValues(alpha: 0.8),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      const Gap(12),
                      Row(
                        children: [
                          Text(
                            '${_radius.toInt()}m',
                            style: const TextStyle(
                              fontFamily: 'SpaceMono',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: ColorTokens.tangerine,
                            ),
                          ),
                          Expanded(
                            child: SliderTheme(
                              data: SliderThemeData(
                                activeTrackColor: ColorTokens.tangerine,
                                inactiveTrackColor:
                                    ColorTokens.silver.withValues(alpha: 0.2),
                                thumbColor: ColorTokens.tangerine,
                                overlayColor:
                                    ColorTokens.tangerine.withValues(
                                  alpha: 0.2,
                                ),
                              ),
                              child: Slider(
                                value: _radius,
                                min: 25,
                                max: 500,
                                divisions: 19,
                                onChanged: isSubmitting
                                    ? null
                                    : (value) =>
                                        setState(() => _radius = value),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],

                    const Gap(16),

                    // Visibility
                    const SectionHeader(label: 'Who Can See It?')
                        .animate()
                        .fadeIn(duration: 200.ms, delay: 200.ms)
                        .slideY(
                          begin: 0.03,
                          duration: 200.ms,
                          delay: 200.ms,
                        ),
                    const Gap(8),
                    Row(
                      children: [
                        Expanded(
                          child: _SelectableButton(
                            label: 'Public',
                            isSelected: _visibility == 'public',
                            enabled: !isSubmitting,
                            onTap: () =>
                                setState(() => _visibility = 'public'),
                          ),
                        ),
                        const Gap(8),
                        Expanded(
                          child: _SelectableButton(
                            label: 'Vibe Only',
                            isSelected: _visibility == 'vibeOnly',
                            enabled: !isSubmitting,
                            onTap: () =>
                                setState(() => _visibility = 'vibeOnly'),
                          ),
                        ),
                      ],
                    ).animate().fadeIn(
                          duration: 200.ms,
                          delay: 200.ms,
                        ).slideY(
                          begin: 0.03,
                          duration: 200.ms,
                          delay: 200.ms,
                        ),

                    const Gap(24),

                    // Submit button
                    SizedBox(
                      width: double.infinity,
                      child: BrandGradientButton(
                        key: const ValueKey('event_create_submit'),
                        label: 'Create Event \u2192',
                        isLoading: isSubmitting,
                        onTap: _isFormValid && !isSubmitting
                            ? () => _onSubmit(
                                  context.read<EventCreateCubit>(),
                                )
                            : null,
                      ),
                    ).animate().fadeIn(
                          duration: 200.ms,
                          delay: 240.ms,
                        ).slideY(
                          begin: 0.03,
                          duration: 200.ms,
                          delay: 240.ms,
                        ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// A selectable vibe chip for event creation.
class _EventVibeChip extends StatelessWidget {
  const _EventVibeChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    this.enabled = true,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? ColorTokens.tangerine : ColorTokens.silver;

    return Semantics(
      label: '$label vibe, ${isSelected ? "selected" : "not selected"}',
      toggled: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: enabled ? onTap : null,
        child: AnimatedScale(
          scale: isSelected ? 0.96 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: ShapeDecoration(
                color: isSelected
                    ? ColorTokens.tangerine.withValues(alpha: 0.1)
                    : Colors.transparent,
                shape: StadiumBorder(
                  side: BorderSide(
                    color: isSelected
                        ? ColorTokens.tangerine
                        : ColorTokens.silver.withValues(alpha: 0.3),
                  ),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 16, color: color),
                  const Gap(6),
                  Text(
                    label,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A selectable duration chip.
class _DurationChip extends StatelessWidget {
  const _DurationChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.enabled = true,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Duration: $label, ${isSelected ? "selected" : "not selected"}',
      toggled: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: enabled ? onTap : null,
        child: AnimatedScale(
          scale: isSelected ? 0.96 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: ShapeDecoration(
                color: isSelected
                    ? ColorTokens.tangerine.withValues(alpha: 0.1)
                    : Colors.transparent,
                shape: StadiumBorder(
                  side: BorderSide(
                    color: isSelected
                        ? ColorTokens.tangerine
                        : ColorTokens.silver.withValues(alpha: 0.3),
                  ),
                ),
              ),
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isSelected
                      ? ColorTokens.tangerine
                      : ColorTokens.silver,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A selectable toggle button for venue/visibility options.
class _SelectableButton extends StatelessWidget {
  const _SelectableButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.enabled = true,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$label, ${isSelected ? "selected" : "not selected"}',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: enabled ? onTap : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected
                ? ColorTokens.tangerine.withValues(alpha: 0.1)
                : Colors.transparent,
            border: Border.all(
              color: isSelected
                  ? ColorTokens.tangerine
                  : ColorTokens.silver.withValues(alpha: 0.3),
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isSelected ? ColorTokens.tangerine : ColorTokens.silver,
            ),
          ),
        ),
      ),
    );
  }
}
