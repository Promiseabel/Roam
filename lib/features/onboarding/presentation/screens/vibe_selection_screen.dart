import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import 'package:roam/core/constants/app_constants.dart';
import 'package:roam/core/enums/vibe_type.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/logic/onboarding_cubit.dart';
import 'package:roam/features/onboarding/presentation/widgets/onboarding_progress_bar.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/brand_gradient_button.dart';
import 'package:roam/shared/widgets/vibe_chip.dart';

/// Vibe selection screen (onboarding step 3).
///
/// User picks at least 2 vibes (max 4). Navigates to /onboarding/permissions.
class VibeSelectionScreen extends StatefulWidget {
  const VibeSelectionScreen({super.key});

  @override
  State<VibeSelectionScreen> createState() => _VibeSelectionScreenState();
}

class _VibeSelectionScreenState extends State<VibeSelectionScreen> {
  final Set<VibeType> _selectedVibes = {};

  static const int _minVibes = 2;

  bool get _isValid => _selectedVibes.length >= _minVibes;

  void _onVibeToggled(VibeType vibe) {
    setState(() {
      if (_selectedVibes.contains(vibe)) {
        _selectedVibes.remove(vibe);
      } else if (_selectedVibes.length < AppConstants.maxVibes) {
        _selectedVibes.add(vibe);
      } else {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text('Max ${AppConstants.maxVibes} vibes selected'),
              duration: Duration(seconds: 2),
            ),
          );
      }
    });
  }

  Future<void> _onNext() async {
    if (!_isValid) return;
    final cubit = context.read<OnboardingCubit>();
    final router = GoRouter.of(context);
    await HapticFeedback.lightImpact();

    AppLogger.info(
      'Vibes selected: ${_selectedVibes.map((v) => v.label).join(', ')}',
      tag: 'Onboarding',
    );

    for (final vibe in _selectedVibes) {
      if (!cubit.selectedVibes.contains(vibe)) {
        cubit.toggleVibe(vibe);
      }
    }

    if (mounted) {
      router.go('/onboarding/permissions');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(8),
              const OnboardingProgressBar(currentStep: 3),
              const Gap(32),
              Text(
                'Pick your vibes',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontFamily: 'Syne',
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  color: ColorTokens.cloudWhite,
                ),
              ),
              const Gap(8),
              const Text(
                'Choose at least 2. You can change these anytime.',
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: ColorTokens.silver,
                ),
              ),
              const Gap(24),
              Wrap(
                key: const ValueKey('vibe_grid'),
                spacing: 8,
                runSpacing: 8,
                children: VibeType.profileVibes.map((vibe) {
                  return VibeChip(
                    vibe: vibe,
                    isSelected: _selectedVibes.contains(vibe),
                    onTap: () => _onVibeToggled(vibe),
                  );
                }).toList(),
              ),
              const Spacer(),
              Center(
                child: Text(
                  '${_selectedVibes.length} selected',
                  style: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ColorTokens.silver,
                  ),
                ),
              ),
              const Gap(8),
              SizedBox(
                width: double.infinity,
                child: BrandGradientButton(
                  key: const ValueKey('onboarding_continue'),
                  label: 'Next \u2192',
                  onTap: _isValid ? _onNext : null,
                ),
              ),
              const Gap(24),
            ],
          )
              .animate()
              .fadeIn(duration: 300.ms, curve: Curves.easeOut)
              .slideY(begin: 0.05, end: 0, duration: 300.ms, curve: Curves.easeOut),
        ),
      ),
    );
  }
}
