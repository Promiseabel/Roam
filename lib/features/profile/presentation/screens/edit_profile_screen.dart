import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import 'package:roam/core/enums/vibe_type.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';
import 'package:roam/features/onboarding/logic/auth_cubit.dart';
import 'package:roam/features/onboarding/logic/auth_state.dart';
import 'package:roam/features/profile/logic/edit_profile_cubit.dart';
import 'package:roam/features/profile/logic/edit_profile_state.dart';
import 'package:roam/features/profile/logic/profile_cubit.dart';
import 'package:roam/features/profile/logic/profile_state.dart';
import 'package:roam/features/profile/presentation/widgets/banner_picker_grid.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/brand_gradient_button.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/section_header.dart';

/// Edit profile — name, photo, banner, vibes.
class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get current user profile from ProfileCubit or AuthCubit
    final userProfile = _resolveUserProfile(context);

    if (userProfile == null) {
      return Scaffold(
        key: const ValueKey('edit_profile_screen'),
        backgroundColor: ColorTokens.ink,
        appBar: AppBar(
          title: const Text('Edit Profile'),
          leading: TextButton(
            onPressed: () => context.pop(),
            child: const Text(
              'Cancel',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: ColorTokens.silver,
              ),
            ),
          ),
        ),
        body: const Center(
          child: Text(
            'Unable to load profile',
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 16,
              color: ColorTokens.silver,
            ),
          ),
        ),
      );
    }

    return BlocProvider<EditProfileCubit>(
      create: (_) => getIt<EditProfileCubit>()..init(userProfile),
      child: _EditProfileView(userProfile: userProfile),
    );
  }

  UserModel? _resolveUserProfile(BuildContext context) {
    // Try ProfileCubit first (has the freshest data)
    try {
      final profileState = context.read<ProfileCubit>().state;
      final profile = profileState.whenOrNull(
        loaded: (profile) => profile,
      );
      if (profile != null) return profile;
    } on Object catch (_) {
      // ProfileCubit not available, fall through
    }

    // Fall back to AuthCubit
    try {
      final authState = context.read<AuthCubit>().state;
      return authState.whenOrNull(
        authenticated: (user) => user,
      );
    } on Object catch (_) {
      return null;
    }
  }
}

class _EditProfileView extends StatelessWidget {
  const _EditProfileView({required this.userProfile});

  final UserModel userProfile;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditProfileCubit, EditProfileState>(
      listener: (context, state) {
        state.whenOrNull(
          saved: () {
            // Refresh parent ProfileCubit
            try {
              unawaited(
                context.read<ProfileCubit>().refresh(userProfile.uid),
              );
            } on Object catch (_) {
              // ProfileCubit may not be in tree
            }
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: ColorTokens.jade,
                content: Text(
                  'Profile updated',
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: ColorTokens.cloudWhite,
                  ),
                ),
              ),
            );
            context.pop();
          },
          error: (message) => ErrorSnackbar.show(context, message),
        );
      },
      builder: (context, state) {
        final isSaving =
            state.whenOrNull(saving: () => true) ?? false;
        final hasChanges = state.whenOrNull(
              initial: (_, __, ___, ____, _____, ______, hasChanges) =>
                  hasChanges,
            ) ??
            false;

        return Scaffold(
          key: const ValueKey('edit_profile_screen'),
          backgroundColor: ColorTokens.ink,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: TextButton(
              onPressed: () => unawaited(_handleCancel(context, hasChanges)),
              child: const Text(
                'Cancel',
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: ColorTokens.silver,
                ),
              ),
            ),
            leadingWidth: 80,
            title: const Text(
              'Edit Profile',
              style: TextStyle(
                fontFamily: 'Syne',
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: ColorTokens.cloudWhite,
              ),
            ),
            centerTitle: true,
            actions: [
              TextButton(
                onPressed: hasChanges && !isSaving
                    ? () => _handleSave(context)
                    : null,
                child: Text(
                  'Save',
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: hasChanges && !isSaving
                        ? ColorTokens.tangerine
                        : ColorTokens.silver.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ],
          ),
          body: _EditProfileBody(
            userProfile: userProfile,
            isSaving: isSaving,
            hasChanges: hasChanges,
          ),
        );
      },
    );
  }

  Future<void> _handleCancel(BuildContext context, bool hasChanges) async {
    if (!hasChanges) {
      context.pop();
      return;
    }

    final shouldDiscard = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: ColorTokens.ink3,
        title: const Text(
          'Discard changes?',
          style: TextStyle(
            fontFamily: 'Syne',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: ColorTokens.cloudWhite,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              'Keep editing',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: ColorTokens.silver,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Discard changes',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ColorTokens.hotPink,
              ),
            ),
          ),
        ],
      ),
    );

    final discard = shouldDiscard ?? false;
    if (discard && context.mounted) {
      context.pop();
    }
  }

  Future<void> _handleSave(BuildContext context) async {
    await HapticFeedback.lightImpact();
    if (context.mounted) {
      unawaited(
        context.read<EditProfileCubit>().saveChanges(userProfile.uid),
      );
    }
  }
}

class _EditProfileBody extends StatelessWidget {
  const _EditProfileBody({
    required this.userProfile,
    required this.isSaving,
    required this.hasChanges,
  });

  final UserModel userProfile;
  final bool isSaving;
  final bool hasChanges;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditProfileCubit, EditProfileState>(
      builder: (context, state) {
        // Extract current values from initial state
        final currentName = state.whenOrNull(
              initial: (profile, editedName, _, __, ___, ____, _____) =>
                  editedName ?? profile.firstName,
            ) ??
            userProfile.firstName;
        final selectedVibes = state.whenOrNull(
              initial: (_, __, ___, ____, _____, vibes, ______) => vibes,
            ) ??
            userProfile.vibes;
        final photoFile = state.whenOrNull(
          initial: (_, __, file, ___, ____, _____, ______) => file,
        );
        final bannerUrl = state.whenOrNull(
          initial: (profile, _, __, url, ___, ____, _____) =>
              url ?? profile.bannerUrl,
        );

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Photo row ─────────────────────────────────────────────
              _PhotoRow(
                photoUrl: userProfile.photoUrl,
                photoFile: photoFile,
                name: currentName,
                onChangePhoto: () => _pickProfilePhoto(context),
              ),

              const Gap(24),

              // ── Banner section ────────────────────────────────────────
              const SectionHeader(label: 'BANNER'),
              const Gap(8),
              BannerPickerGrid(
                selectedBannerUrl: bannerUrl,
                onGradientSelected: (url) {
                  context.read<EditProfileCubit>().setBannerUrl(url);
                },
                onUploadTapped: (file) {
                  context.read<EditProfileCubit>().setBannerFile(file);
                },
              ),

              const Gap(24),

              // ── Name section ──────────────────────────────────────────
              const SectionHeader(label: 'FIRST NAME'),
              const Gap(8),
              _NameField(initialName: currentName),

              const Gap(24),

              // ── Vibes section ─────────────────────────────────────────
              const SectionHeader(label: 'YOUR VIBES'),
              const Gap(8),
              _VibesSelector(selectedVibes: selectedVibes),

              const Gap(32),

              // ── Save button ───────────────────────────────────────────
              SizedBox(
                width: double.infinity,
                child: BrandGradientButton(
                  label: 'Save changes',
                  isLoading: isSaving,
                  onTap: hasChanges && !isSaving
                      ? () async {
                          await HapticFeedback.lightImpact();
                          if (context.mounted) {
                            unawaited(
                              context
                                  .read<EditProfileCubit>()
                                  .saveChanges(userProfile.uid),
                            );
                          }
                        }
                      : null,
                ),
              ),

              const Gap(32),
            ],
          )
              .animate()
              .fadeIn(duration: 300.ms)
              .slideY(begin: 0.03, end: 0, duration: 300.ms),
        );
      },
    );
  }

  Future<void> _pickProfilePhoto(BuildContext context) async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );

      if (picked == null) return;
      if (context.mounted) {
        context.read<EditProfileCubit>().setPhotoFile(File(picked.path));
      }
    } on Exception catch (e, st) {
      AppLogger.error(
        'Profile photo pick failed',
        tag: 'EditProfileScreen',
        error: e,
        stackTrace: st,
      );
    }
  }
}

class _PhotoRow extends StatelessWidget {
  const _PhotoRow({
    required this.photoUrl,
    required this.photoFile,
    required this.name,
    required this.onChangePhoto,
  });

  final String? photoUrl;
  final File? photoFile;
  final String name;
  final VoidCallback onChangePhoto;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Avatar
        SizedBox(
          width: 56,
          height: 56,
          child: ClipOval(
            child: photoFile != null
                ? Image.file(
                    photoFile!,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                  )
                : photoUrl != null
                    ? CachedNetworkImage(
                        imageUrl: photoUrl!,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => const ColoredBox(
                          color: ColorTokens.ink3,
                          child: Icon(
                            Icons.person,
                            color: ColorTokens.silver,
                            size: 28,
                          ),
                        ),
                        errorWidget: (_, __, ___) => const ColoredBox(
                          color: ColorTokens.ink3,
                          child: Icon(
                            Icons.person,
                            color: ColorTokens.silver,
                            size: 28,
                          ),
                        ),
                      )
                    : const ColoredBox(
                        color: ColorTokens.ink3,
                        child: Icon(
                          Icons.person,
                          color: ColorTokens.silver,
                          size: 28,
                        ),
                      ),
          ),
        ),
        const Gap(12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: ColorTokens.cloudWhite,
                ),
              ),
              GestureDetector(
                onTap: onChangePhoto,
                behavior: HitTestBehavior.opaque,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Change profile photo',
                      style: TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: ColorTokens.tangerine,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NameField extends StatefulWidget {
  const _NameField({required this.initialName});

  final String initialName;

  @override
  State<_NameField> createState() => _NameFieldState();
}

class _NameFieldState extends State<_NameField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      maxLength: 20,
      style: const TextStyle(
        fontFamily: 'DMSans',
        fontSize: 16,
        color: ColorTokens.cloudWhite,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: ColorTokens.ink3,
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
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      onChanged: (value) {
        context.read<EditProfileCubit>().setName(value);
      },
    );
  }
}

class _VibesSelector extends StatelessWidget {
  const _VibesSelector({required this.selectedVibes});

  final List<String> selectedVibes;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: VibeType.profileVibes.map((vibe) {
        final isSelected = selectedVibes.contains(vibe.label);
        return _SelectableVibeChip(
          vibe: vibe,
          isSelected: isSelected,
          onTap: () {
            final cubit = context.read<EditProfileCubit>();
            final added = cubit.toggleVibe(vibe.label);
            if (!added && !isSelected) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Maximum 4 vibes',
                      style: TextStyle(
                        fontFamily: 'DMSans',
                        fontSize: 14,
                        color: ColorTokens.cloudWhite,
                      ),
                    ),
                    duration: Duration(seconds: 2),
                  ),
                );
            }
          },
        );
      }).toList(),
    );
  }
}

class _SelectableVibeChip extends StatefulWidget {
  const _SelectableVibeChip({
    required this.vibe,
    required this.isSelected,
    required this.onTap,
  });

  final VibeType vibe;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_SelectableVibeChip> createState() => _SelectableVibeChipState();
}

class _SelectableVibeChipState extends State<_SelectableVibeChip> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final color =
        widget.isSelected ? ColorTokens.tangerine : ColorTokens.silver;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          constraints: const BoxConstraints(minHeight: 36),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: ShapeDecoration(
            color: widget.isSelected
                ? ColorTokens.tangerine.withValues(alpha: 0.1)
                : Colors.transparent,
            shape: StadiumBorder(
              side: BorderSide(
                color: widget.isSelected
                    ? ColorTokens.tangerine
                    : ColorTokens.silver.withValues(alpha: 0.3),
              ),
            ),
          ),
          child: Text(
            widget.vibe.label,
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}
