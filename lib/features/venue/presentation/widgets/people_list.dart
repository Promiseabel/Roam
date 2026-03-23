import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/features/check_in/data/models/check_in_model.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/user_row.dart';

/// A list of checked-in users at a venue, each with a Wave button.
///
/// Staggered entrance animation: each row fades in + slides up with
/// an 80ms interval per item.
class PeopleList extends StatelessWidget {
  const PeopleList({
    required this.checkIns,
    this.onWaveTap,
    super.key,
  });

  final List<CheckInModel> checkIns;
  final ValueChanged<CheckInModel>? onWaveTap;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: checkIns.length,
      itemBuilder: (context, index) {
        final checkIn = checkIns[index];
        return UserRow(
          name: checkIn.userName,
          subtitle: checkIn.vibe,
          photoUrl: checkIn.userPhotoUrl,
          trailing: onWaveTap != null
              ? _WaveButton(
                  key: ValueKey('wave_button_${checkIn.userId}'),
                  onTap: () => onWaveTap?.call(checkIn),
                )
              : null,
        )
            .animate()
            .fadeIn(
              duration: 300.ms,
              delay: Duration(milliseconds: 80 * index),
            )
            .slideY(
              begin: 0.05,
              duration: 300.ms,
              delay: Duration(milliseconds: 80 * index),
              curve: Curves.easeOut,
            );
      },
    );
  }
}

class _WaveButton extends StatefulWidget {
  const _WaveButton({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  State<_WaveButton> createState() => _WaveButtonState();
}

class _WaveButtonState extends State<_WaveButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Wave at this person',
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: () async {
          await HapticFeedback.lightImpact();
          widget.onTap();
        },
        child: AnimatedScale(
          scale: _isPressed ? 0.96 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              border: Border.all(
                color: ColorTokens.tangerine,
                width: 1.5,
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  LucideIcons.hand,
                  size: 16,
                  color: ColorTokens.tangerine,
                ),
                Gap(6),
                Text(
                  'Wave',
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: ColorTokens.tangerine,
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
