import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import 'package:roam/core/constants/app_constants.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/logic/onboarding_cubit.dart';
import 'package:roam/features/onboarding/presentation/widgets/onboarding_progress_bar.dart';
import 'package:roam/features/onboarding/presentation/widgets/photo_picker_circle.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/brand_gradient_button.dart';
import 'package:roam/shared/widgets/section_header.dart';

/// Name and photo setup screen (onboarding step 2).
///
/// Collects first name (1-20 chars) and profile photo.
/// Navigates to /onboarding/vibes on completion.
class NamePhotoScreen extends StatefulWidget {
  const NamePhotoScreen({super.key});

  @override
  State<NamePhotoScreen> createState() => _NamePhotoScreenState();
}

class _NamePhotoScreenState extends State<NamePhotoScreen> {
  final _nameController = TextEditingController();
  File? _photoFile;

  bool get _isValid =>
      _nameController.text.trim().isNotEmpty &&
      _nameController.text.trim().length <= AppConstants.maxFirstNameLength &&
      _photoFile != null;

  void _onPhotoSelected(File file) {
    setState(() => _photoFile = file);
  }

  Future<void> _onNext() async {
    if (!_isValid) return;
    await HapticFeedback.lightImpact();
    if (!mounted) return;

    final name = _nameController.text.trim();
    AppLogger.info('Name+Photo complete: $name', tag: 'Onboarding');

    context.read<OnboardingCubit>()
      ..setName(name)
      ..setPhoto(_photoFile!);

    context.go('/onboarding/vibes');
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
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
              const OnboardingProgressBar(currentStep: 2),
              const Gap(32),
              Text(
                "What's your name?",
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontFamily: 'Syne',
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  color: ColorTokens.cloudWhite,
                ),
              ),
              const Gap(8),
              const Text(
                'This is how people will see you on Roam.',
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: ColorTokens.silver,
                ),
              ),
              const Gap(32),
              Center(
                child: PhotoPickerCircle(
                  photoFile: _photoFile,
                  onPhotoSelected: _onPhotoSelected,
                ),
              ),
              const Gap(24),
              const SectionHeader(label: 'First Name'),
              const Gap(12),
              TextField(
                key: const ValueKey('name_input'),
                controller: _nameController,
                maxLength: AppConstants.maxFirstNameLength,
                onChanged: (_) => setState(() {}),
                textCapitalization: TextCapitalization.words,
                style: const TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: ColorTokens.cloudWhite,
                ),
                decoration: InputDecoration(
                  hintText: 'Your first name',
                  hintStyle: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: ColorTokens.silver.withValues(alpha: 0.5),
                  ),
                  filled: true,
                  fillColor: ColorTokens.inkSurface,
                  counterStyle: const TextStyle(
                    fontFamily: 'SpaceMono',
                    fontSize: 11,
                    color: ColorTokens.silver,
                  ),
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
              const Spacer(),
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
