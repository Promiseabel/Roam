import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/core/constants/app_constants.dart';
import 'package:roam/features/collabs/data/models/collab_proposal.dart';
import 'package:roam/features/collabs/logic/collab_propose_cubit.dart';
import 'package:roam/features/collabs/logic/collab_propose_state.dart';
import 'package:roam/features/onboarding/logic/auth_cubit.dart';
import 'package:roam/features/onboarding/logic/auth_state.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/brand_gradient_button.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/outline_button.dart' as roam;
import 'package:roam/shared/widgets/section_header.dart';
import 'package:roam/shared/widgets/user_avatar.dart';

/// Plan Something screen — propose a planned collab with Where/When/Note.
///
/// Route: `/collabs/plan/:context` where context can be a waveId or collabId.
/// When launched from a spontaneous collab, `parentCollabId` is set automatically.
class PlanSomethingScreen extends StatefulWidget {
  const PlanSomethingScreen({
    required this.contextId,
    this.partnerName,
    this.partnerPhotoUrl,
    this.venueName,
    this.parentCollabId,
    this.waveId,
    this.toUserId,
    super.key,
  });

  /// The context ID — can be a waveId or collabId depending on entry point.
  final String contextId;

  /// Partner's display name (passed via query params).
  final String? partnerName;

  /// Partner's photo URL (passed via query params).
  final String? partnerPhotoUrl;

  /// Venue name for pre-filling the Where field.
  final String? venueName;

  /// If launched from a spontaneous collab, the parent collab ID.
  final String? parentCollabId;

  /// The wave ID for the collab proposal.
  final String? waveId;

  /// The recipient user ID for the collab proposal.
  final String? toUserId;

  @override
  State<PlanSomethingScreen> createState() => _PlanSomethingScreenState();
}

class _PlanSomethingScreenState extends State<PlanSomethingScreen> {
  final _whereController = TextEditingController();
  final _noteController = TextEditingController();
  bool _isInPerson = true;
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = _nearestHalfHour();

  static TimeOfDay _nearestHalfHour() {
    final now = TimeOfDay.now();
    final minutes = now.minute < 30 ? 30 : 0;
    final hour = now.minute < 30 ? now.hour : now.hour + 1;
    return TimeOfDay(hour: hour % 24, minute: minutes);
  }

  @override
  void initState() {
    super.initState();
    if (widget.venueName != null && widget.venueName!.isNotEmpty) {
      _whereController.text = widget.venueName!;
    }
  }

  @override
  void dispose() {
    _whereController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  String get _effectiveWaveId => widget.waveId ?? widget.contextId;

  String get _formattedDate {
    final now = DateTime.now();
    if (_selectedDate.year == now.year &&
        _selectedDate.month == now.month &&
        _selectedDate.day == now.day) {
      return 'Today';
    }
    final tomorrow = now.add(const Duration(days: 1));
    if (_selectedDate.year == tomorrow.year &&
        _selectedDate.month == tomorrow.month &&
        _selectedDate.day == tomorrow.day) {
      return 'Tomorrow';
    }
    return DateFormat('MMM d').format(_selectedDate);
  }

  String get _formattedTime => _selectedTime.format(context);

  String get _whenString {
    return '$_formattedDate at $_formattedTime';
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  Future<void> _submit(BuildContext context) async {
    final where = _whereController.text.trim();
    if (where.isEmpty) {
      ErrorSnackbar.show(context, 'Where do you want to meet?');
      return;
    }

    final authState = context.read<AuthCubit>().state;
    final user = authState.maybeWhen(
      authenticated: (user) => user,
      orElse: () => null,
    );
    if (user == null) return;

    final format = _isInPerson ? 'inPerson' : 'virtual';
    final note = _noteController.text.trim();

    await context.read<CollabProposeCubit>().propose(
          proposal: CollabProposal(
            toUserId: widget.toUserId ?? '',
            waveId: _effectiveWaveId,
            where: where,
            when: _whenString,
            format: format,
            note: note.isEmpty ? null : note,
            parentCollabId: widget.parentCollabId,
          ),
          currentUser: user,
        );
  }

  @override
  Widget build(BuildContext context) {
    final displayName = widget.partnerName ?? 'your match';

    return BlocProvider<CollabProposeCubit>(
      create: (_) => getIt<CollabProposeCubit>(),
      child: BlocConsumer<CollabProposeCubit, CollabProposeState>(
        listener: (context, state) {
          state.maybeWhen(
            success: (collab) {
              unawaited(HapticFeedback.lightImpact());
              context.go('/collabs');
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Plan sent to $displayName!'),
                  backgroundColor: ColorTokens.jade,
                ),
              );
            },
            error: (message) {
              ErrorSnackbar.show(context, message);
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          final isSubmitting = state.maybeWhen(
            submitting: () => true,
            orElse: () => false,
          );

          return Scaffold(
            key: const ValueKey('plan_something_screen'),
            appBar: AppBar(
              leading: const BackButton(),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // -- Header --
                    const Text(
                      'Plan Something',
                      style: TextStyle(
                        fontFamily: 'Syne',
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: ColorTokens.cloudWhite,
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 300.ms)
                        .slideY(begin: 0.03, end: 0),
                    const Gap(4),
                    const Text(
                      'Propose a meetup for later',
                      style: TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: ColorTokens.silver,
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 60.ms, duration: 300.ms)
                        .slideY(begin: 0.03, end: 0),
                    const Gap(16),

                    // -- Partner info card --
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: ColorTokens.inkSurface,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          UserAvatar(
                            imageUrl: widget.partnerPhotoUrl,
                          ),
                          const Gap(12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  displayName,
                                  style: const TextStyle(
                                    fontFamily: 'DMSans',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: ColorTokens.cloudWhite,
                                  ),
                                ),
                                Row(
                                  children: [
                                    const Text(
                                      '\u{1F91D} Mutual wave',
                                      style: TextStyle(
                                        fontFamily: 'DMSans',
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                        color: ColorTokens.jade,
                                      ),
                                    ),
                                    if (widget.venueName != null) ...[
                                      const Text(
                                        ' \u2022 ',
                                        style: TextStyle(
                                          fontFamily: 'DMSans',
                                          fontSize: 13,
                                          color: ColorTokens.silver,
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          widget.venueName!,
                                          style: const TextStyle(
                                            fontFamily: 'DMSans',
                                            fontSize: 13,
                                            color: ColorTokens.silver,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 120.ms, duration: 300.ms)
                        .slideY(begin: 0.03, end: 0),
                    const Gap(24),

                    // -- WHERE section --
                    const SectionHeader(label: 'WHERE')
                        .animate()
                        .fadeIn(delay: 180.ms, duration: 300.ms)
                        .slideY(begin: 0.03, end: 0),
                    const Gap(12),
                    Row(
                      children: [
                        Expanded(
                          child: roam.OutlineButton(
                            key: const ValueKey('type_in_person'),
                            label: 'In person',
                            icon: LucideIcons.mapPin,
                            isSelected: _isInPerson,
                            onTap: isSubmitting
                                ? null
                                : () => setState(() => _isInPerson = true),
                          ),
                        ),
                        const Gap(8),
                        Expanded(
                          child: roam.OutlineButton(
                            key: const ValueKey('type_virtual'),
                            label: 'Virtual',
                            icon: LucideIcons.video,
                            isSelected: !_isInPerson,
                            onTap: isSubmitting
                                ? null
                                : () => setState(() => _isInPerson = false),
                          ),
                        ),
                      ],
                    )
                        .animate()
                        .fadeIn(delay: 240.ms, duration: 300.ms)
                        .slideY(begin: 0.03, end: 0),
                    const Gap(12),
                    Semantics(
                      label: 'Meeting location',
                      child: TextField(
                        key: const ValueKey('where_field'),
                        controller: _whereController,
                        enabled: !isSubmitting,
                        style: const TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 14,
                          color: ColorTokens.cloudWhite,
                        ),
                        decoration: InputDecoration(
                          hintText: 'e.g. Grounded Coffee, same spot',
                          hintStyle: const TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 14,
                            color: ColorTokens.silver,
                          ),
                          filled: true,
                          fillColor: ColorTokens.inkSurface,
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
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 300.ms, duration: 300.ms)
                        .slideY(begin: 0.03, end: 0),
                    const Gap(24),

                    // -- WHEN section --
                    const SectionHeader(label: 'WHEN')
                        .animate()
                        .fadeIn(delay: 360.ms, duration: 300.ms)
                        .slideY(begin: 0.03, end: 0),
                    const Gap(12),
                    Row(
                      children: [
                        Expanded(
                          child: Semantics(
                            label: 'Meeting date: $_formattedDate',
                            button: true,
                            child: _DateTimeButton(
                              key: const ValueKey('date_picker'),
                              icon: LucideIcons.calendar,
                              label: _formattedDate,
                              onTap: isSubmitting ? null : _pickDate,
                            ),
                          ),
                        ),
                        const Gap(8),
                        Expanded(
                          child: Semantics(
                            label: 'Meeting time: $_formattedTime',
                            button: true,
                            child: _DateTimeButton(
                              key: const ValueKey('time_picker'),
                              icon: LucideIcons.clock,
                              label: _formattedTime,
                              onTap: isSubmitting ? null : _pickTime,
                            ),
                          ),
                        ),
                      ],
                    )
                        .animate()
                        .fadeIn(delay: 420.ms, duration: 300.ms)
                        .slideY(begin: 0.03, end: 0),
                    const Gap(24),

                    // -- NOTE section --
                    const SectionHeader(label: 'NOTE (OPTIONAL)')
                        .animate()
                        .fadeIn(delay: 480.ms, duration: 300.ms)
                        .slideY(begin: 0.03, end: 0),
                    const Gap(12),
                    TextField(
                      key: const ValueKey('note_field'),
                      controller: _noteController,
                      enabled: !isSubmitting,
                      maxLines: 3,
                      maxLength: AppConstants.maxCollabNoteLength,
                      style: const TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 14,
                        color: ColorTokens.cloudWhite,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Add a note for $displayName...',
                        hintStyle: const TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 14,
                          color: ColorTokens.silver,
                        ),
                        filled: true,
                        fillColor: ColorTokens.inkSurface,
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
                    )
                        .animate()
                        .fadeIn(delay: 540.ms, duration: 300.ms)
                        .slideY(begin: 0.03, end: 0),
                    const Gap(32),

                    // -- Submit button --
                    SizedBox(
                      width: double.infinity,
                      child: BrandGradientButton(
                        key: const ValueKey('send_plan_cta'),
                        label: 'Send Plan',
                        icon: LucideIcons.send,
                        isLoading: isSubmitting,
                        onTap: isSubmitting ? null : () => _submit(context),
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 600.ms, duration: 300.ms)
                        .slideY(begin: 0.03, end: 0),
                    const Gap(32),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// A tappable date/time picker button with icon and label.
class _DateTimeButton extends StatelessWidget {
  const _DateTimeButton({
    required this.icon,
    required this.label,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: ColorTokens.inkSurface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: ColorTokens.silver.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: ColorTokens.silver),
            const Gap(8),
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: ColorTokens.cloudWhite,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
