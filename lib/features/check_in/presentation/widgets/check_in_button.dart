import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:roam/features/check_in/logic/check_in_cubit.dart';
import 'package:roam/features/check_in/logic/check_in_state.dart';
import 'package:roam/shared/theme/brand_gradient.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// Contextual check-in button that reflects the current check-in state.
///
/// States:
/// - **initial + within proximity**: "Check in here" (gradient)
/// - **initial + too far**: "Too far to check in" (disabled)
/// - **checkedIn at THIS venue**: "Checked in" (Jade outline)
/// - **checkedIn at ANOTHER venue**: "Check in here" (gradient, auto-checkouts)
/// - **checkingIn**: Loading spinner
class CheckInButton extends StatelessWidget {
  const CheckInButton({
    required this.venueId,
    required this.isWithinProximity,
    required this.onCheckInTap,
    super.key,
  });

  final String venueId;
  final bool isWithinProximity;
  final VoidCallback onCheckInTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckInCubit, CheckInState>(
      builder: (context, state) {
        return switch (state) {
          CheckInCheckingIn() => _buildLoading(),
          CheckInCheckedIn(:final checkIn)
              when checkIn.venueId == venueId =>
            _buildCheckedIn(),
          CheckInCheckedIn() => _buildGradientButton(
              label: 'Check in here',
              icon: LucideIcons.mapPin,
              onTap: onCheckInTap,
            ),
          _ when isWithinProximity => _buildGradientButton(
              label: 'Check in here',
              icon: LucideIcons.mapPin,
              onTap: onCheckInTap,
            ),
          _ => _buildDisabled(),
        };
      },
    );
  }

  Widget _buildGradientButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return _AnimatedButton(
      key: const ValueKey('check_in_button'),
      onTap: () async {
        await HapticFeedback.mediumImpact();
        onTap();
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: BrandGradient.gradient,
          borderRadius: BorderRadius.circular(100),
        ),
        child: SizedBox(
          height: 52,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: ColorTokens.cloudWhite),
              const Gap(8),
              Text(
                label,
                style: const TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: ColorTokens.cloudWhite,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheckedIn() {
    return Semantics(
      label: 'Checked in at this venue',
      child: Container(
        key: const ValueKey('check_in_button'),
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: ColorTokens.jade, width: 1.5),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(LucideIcons.check, size: 18, color: ColorTokens.jade),
            Gap(8),
            Text(
              'Checked in',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ColorTokens.jade,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDisabled() {
    return Semantics(
      label: 'Too far to check in',
      child: Container(
        key: const ValueKey('check_in_button'),
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: ColorTokens.ink3,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.lock,
              size: 16,
              color: ColorTokens.silver.withValues(alpha: 0.5),
            ),
            const Gap(8),
            Text(
              'Too far to check in',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ColorTokens.silver.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Semantics(
      label: 'Checking in',
      child: Container(
        key: const ValueKey('check_in_button'),
        height: 52,
        decoration: BoxDecoration(
          gradient: BrandGradient.gradient,
          borderRadius: BorderRadius.circular(100),
        ),
        child: const Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: ColorTokens.cloudWhite,
            ),
          ),
        ),
      ),
    );
  }
}

/// Small stateful wrapper for press-down scale animation.
class _AnimatedButton extends StatefulWidget {
  const _AnimatedButton({
    required this.onTap,
    required this.child,
    super.key,
  });

  final VoidCallback onTap;
  final Widget child;

  @override
  State<_AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<_AnimatedButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Check in here',
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _isPressed ? 0.96 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: widget.child,
        ),
      ),
    );
  }
}
