import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/logic/onboarding_cubit.dart';
import 'package:roam/features/onboarding/logic/onboarding_state.dart';
import 'package:roam/features/onboarding/presentation/widgets/onboarding_progress_bar.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/brand_gradient_button.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/outline_button.dart' as roam;

/// Permissions screen (onboarding step 4).
///
/// Requests location (required) and notification (optional) permissions.
/// Navigates to /discover on completion.
class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key});

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  bool _locationGranted = false;
  bool _notificationsGranted = false;
  bool _isLoading = false;

  bool get _canProceed => _locationGranted;

  @override
  void initState() {
    super.initState();
    unawaited(_checkExistingPermissions());
  }

  Future<void> _checkExistingPermissions() async {
    final locationStatus = await Permission.locationWhenInUse.status;
    final notificationStatus = await Permission.notification.status;

    if (mounted) {
      setState(() {
        _locationGranted = locationStatus.isGranted;
        _notificationsGranted = notificationStatus.isGranted;
      });
    }
  }

  Future<void> _requestLocation() async {
    final cubit = context.read<OnboardingCubit>();
    await HapticFeedback.lightImpact();
    AppLogger.info('Requesting location permission', tag: 'Onboarding');

    final status = await Permission.locationWhenInUse.status;
    if (status.isPermanentlyDenied) {
      if (mounted) await _showSettingsDialog('Location');
      return;
    }

    await cubit.requestLocationPermission();

    if (mounted) {
      setState(() {
        _locationGranted = cubit.locationGranted;
      });
    }
  }

  Future<void> _requestNotifications() async {
    final cubit = context.read<OnboardingCubit>();
    await HapticFeedback.lightImpact();
    AppLogger.info('Requesting notification permission', tag: 'Onboarding');

    final status = await Permission.notification.status;
    if (status.isPermanentlyDenied) {
      if (mounted) await _showSettingsDialog('Notifications');
      return;
    }

    await cubit.requestNotificationPermission();

    if (mounted) {
      setState(() {
        _notificationsGranted = cubit.notificationsGranted;
      });
    }
  }

  Future<void> _showSettingsDialog(String permission) async {
    final opened = await showDialog<bool?>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: ColorTokens.inkSurface,
        title: Text(
          '$permission Denied',
          style: const TextStyle(
            fontFamily: 'Syne',
            fontWeight: FontWeight.w600,
            color: ColorTokens.cloudWhite,
          ),
        ),
        content: Text(
          '$permission was previously denied. Please enable it in Settings.',
          style: const TextStyle(
            fontFamily: 'DMSans',
            color: ColorTokens.silver,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
    if (opened ?? false) {
      await openAppSettings();
    }
  }

  Future<void> _onStartRoaming() async {
    if (!_canProceed) return;
    final cubit = context.read<OnboardingCubit>();
    await HapticFeedback.lightImpact();
    setState(() => _isLoading = true);

    AppLogger.info('Onboarding complete, starting Roam', tag: 'Onboarding');

    await cubit.completeOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocListener<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          saving: () {},
          complete: () {
            if (mounted) context.go('/discover');
          },
          error: (message) {
            if (mounted) {
              setState(() => _isLoading = false);
              ErrorSnackbar.show(context, message);
            }
          },
        );
      },
      child: Scaffold(
        body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(8),
              const OnboardingProgressBar(currentStep: 4),
              const Gap(32),
              Text(
                'Almost there!',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontFamily: 'Syne',
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  color: ColorTokens.cloudWhite,
                ),
              ),
              const Gap(8),
              const Text(
                'Roam needs a few permissions to work.',
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: ColorTokens.silver,
                ),
              ),
              const Gap(32),
              _PermissionTile(
                icon: LucideIcons.mapPin,
                title: 'Location',
                description: 'Find venues and people near you',
                isGranted: _locationGranted,
                onRequest: _requestLocation,
              ),
              const Gap(16),
              _PermissionTile(
                icon: LucideIcons.bell,
                title: 'Notifications',
                description: 'Know when someone waves at you',
                isGranted: _notificationsGranted,
                onRequest: _requestNotifications,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: BrandGradientButton(
                  key: const ValueKey('onboarding_continue'),
                  label: 'Start Roaming \u2192',
                  isLoading: _isLoading,
                  onTap: _canProceed ? _onStartRoaming : null,
                ),
              ),
              const Gap(24),
            ],
          )
              .animate()
              .fadeIn(duration: 300.ms, curve: Curves.easeOut)
              .slideY(
                  begin: 0.05,
                  end: 0,
                  duration: 300.ms,
                  curve: Curves.easeOut,
              ),
          ),
        ),
      ),
    );
  }
}

/// A single permission row with icon, title, description,
/// and either a checkmark (granted) or "Allow" button (pending).
class _PermissionTile extends StatelessWidget {
  const _PermissionTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.isGranted,
    required this.onRequest,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool isGranted;
  final VoidCallback onRequest;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorTokens.inkSurface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: ColorTokens.ink3,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: ColorTokens.silver),
          ),
          const Gap(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: ColorTokens.cloudWhite,
                  ),
                ),
                const Gap(2),
                Text(
                  description,
                  style: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: ColorTokens.silver,
                  ),
                ),
              ],
            ),
          ),
          const Gap(12),
          if (isGranted)
            const Icon(
              LucideIcons.checkCircle2,
              size: 24,
              color: ColorTokens.jade,
            )
                .animate()
                .scale(
                  begin: Offset.zero,
                  end: const Offset(1, 1),
                  curve: Curves.elasticOut,
                  duration: 600.ms,
                )
          else
            roam.OutlineButton(
              label: 'Allow',
              onTap: onRequest,
            ),
        ],
      ),
    );
  }
}
