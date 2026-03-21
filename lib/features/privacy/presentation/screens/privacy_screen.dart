import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:roam/core/enums/vibe_type.dart';
import 'package:roam/features/privacy/logic/privacy_cubit.dart';
import 'package:roam/features/privacy/logic/privacy_state.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/section_header.dart';
import 'package:roam/shared/widgets/vibe_chip.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Privacy settings — wave filter, vibe filter.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = getIt<PrivacyCubit>();
        unawaited(cubit.load());
        return cubit;
      },
      child: const _PrivacyView(),
    );
  }
}

class _PrivacyView extends StatelessWidget {
  const _PrivacyView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('privacy_screen'),
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Privacy'),
      ),
      body: BlocConsumer<PrivacyCubit, PrivacyState>(
        listener: (context, state) {
          state.maybeWhen(
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: ColorTokens.hotPink,
                ),
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const _PrivacySkeleton(),
            loaded: (waveFilter, allowedVibes) => _PrivacyBody(
              waveFilter: waveFilter,
              allowedVibes: allowedVibes,
            ),
            saving: (waveFilter, allowedVibes) => _PrivacyBody(
              waveFilter: waveFilter,
              allowedVibes: allowedVibes,
            ),
            error: (_) => const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _PrivacyBody extends StatelessWidget {
  const _PrivacyBody({
    required this.waveFilter,
    required this.allowedVibes,
  });

  final String waveFilter;
  final List<String> allowedVibes;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PrivacyCubit>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(label: 'WHO CAN WAVE AT ME'),
          const Gap(8),
          const Text(
            "Control who can send you waves when you're checked in at a venue.",
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 14,
              color: ColorTokens.silver,
            ),
          ),
          const Gap(16),
          _RadioOption(
            title: 'Everyone',
            subtitle: 'Anyone checked in nearby can wave at you',
            isSelected: waveFilter == 'everyone',
            onTap: () {
              unawaited(HapticFeedback.lightImpact());
              unawaited(cubit.setWaveFilter('everyone'));
            },
          ),
          const Gap(8),
          _RadioOption(
            title: 'Vibe match only',
            subtitle: 'Only people with specific vibes can wave',
            isSelected: waveFilter == 'vibeMatchOnly',
            onTap: () {
              unawaited(HapticFeedback.lightImpact());
              unawaited(cubit.setWaveFilter('vibeMatchOnly'));
            },
          ),
          const Gap(16),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: waveFilter == 'vibeMatchOnly'
                ? _AllowedVibesSection(
                    key: const ValueKey('allowed_vibes'),
                    allowedVibes: allowedVibes,
                    onToggle: (vibe) {
                      unawaited(HapticFeedback.lightImpact());
                      unawaited(cubit.toggleAllowedVibe(vibe));
                    },
                  )
                    .animate()
                    .fadeIn(duration: 300.ms)
                    .slideY(begin: 0.05, duration: 300.ms)
                : const SizedBox.shrink(key: ValueKey('no_vibes')),
          ),
          const Gap(32),
          const SectionHeader(label: 'ABOUT YOUR VISIBILITY'),
          const Gap(8),
          const Text(
            "You are only visible to others when you're actively checked in "
            'at a venue. Checking out immediately removes you from all people '
            'lists. Your exact location is never shared — only your venue.',
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 14,
              color: ColorTokens.silver,
              height: 1.5,
            ),
          ),
          const Gap(32),
        ],
      ),
    );
  }
}

class _AllowedVibesSection extends StatelessWidget {
  const _AllowedVibesSection({
    required this.allowedVibes,
    required this.onToggle,
    super.key,
  });

  final List<String> allowedVibes;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(label: 'ALLOWED VIBES'),
        const Gap(8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: VibeType.venueVibes.map((vibe) {
            final isSelected = allowedVibes.contains(vibe.label);
            return Semantics(
              label: '${vibe.label} vibe filter',
              selected: isSelected,
              child: VibeChip(
                vibe: vibe,
                isSelected: isSelected,
                onTap: () => onToggle(vibe.label),
              ),
            );
          }).toList(),
        ),
        const Gap(8),
        const Text(
          'Select which vibes are allowed to wave at you. '
          'If none are selected, no one with vibe match only can wave.',
          style: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 13,
            color: ColorTokens.silver,
          ),
        ),
      ],
    );
  }
}

class _RadioOption extends StatelessWidget {
  const _RadioOption({
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$title: $subtitle',
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? ColorTokens.tangerine.withValues(alpha: 0.08)
                  : ColorTokens.inkSurface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? ColorTokens.tangerine
                    : ColorTokens.silver.withValues(alpha: 0.15),
              ),
            ),
            child: Row(
              children: [
                _RadioCircle(isSelected: isSelected),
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
                      const Gap(2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 13,
                          color: ColorTokens.silver,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RadioCircle extends StatelessWidget {
  const _RadioCircle({required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? ColorTokens.tangerine : ColorTokens.silver,
          width: isSelected ? 2 : 1.5,
        ),
      ),
      child: isSelected
          ? Center(
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorTokens.tangerine,
                ),
              ),
            )
          : null,
    );
  }
}

class _PrivacySkeleton extends StatelessWidget {
  const _PrivacySkeleton();

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(label: 'WHO CAN WAVE AT ME'),
            const Gap(8),
            const Text(
              'Control who can send you waves nearby.',
              style: TextStyle(fontSize: 14),
            ),
            const Gap(16),
            Container(
              height: 56,
              decoration: BoxDecoration(
                color: ColorTokens.inkSurface,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const Gap(8),
            Container(
              height: 56,
              decoration: BoxDecoration(
                color: ColorTokens.inkSurface,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const Gap(32),
            const SectionHeader(label: 'ABOUT YOUR VISIBILITY'),
            const Gap(8),
            const Text(
              'You are only visible when checked in at a venue.',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
