import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// A vote button used on the collab incoming screen for Where/When voting.
///
/// Two variants:
/// - "Works" (mint outline, fills on select)
/// - "Suggest different" (silver outline)
class VoteButton extends StatefulWidget {
  const VoteButton({
    required this.label,
    required this.onTap,
    this.isSelected = false,
    this.isMint = true,
    super.key,
  });

  final String label;
  final VoidCallback? onTap;
  final bool isSelected;
  final bool isMint;

  @override
  State<VoteButton> createState() => _VoteButtonState();
}

class _VoteButtonState extends State<VoteButton> {
  bool _isPressed = false;

  Future<void> _handleTap() async {
    if (widget.onTap == null) return;
    await HapticFeedback.lightImpact();
    widget.onTap!();
  }

  @override
  Widget build(BuildContext context) {
    final accentColor =
        widget.isMint ? ColorTokens.roamMint : ColorTokens.silver;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: _handleTap,
      child: AnimatedScale(
        scale: _isPressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? accentColor.withValues(alpha: 0.15)
                : Colors.transparent,
            border: Border.all(
              color: accentColor.withValues(alpha: widget.isSelected ? 1.0 : 0.4),
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(100),
          ),
          alignment: Alignment.center,
          child: Text(
            widget.label,
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: accentColor,
            ),
          ),
        ),
      ),
    );
  }
}
