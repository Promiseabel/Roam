import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// A pill-shaped outline button with tangerine border.
///
/// When [isSelected] is true, fills with tangerine at 10% opacity.
/// Features press-down scale animation (0.96) and haptic feedback.
class OutlineButton extends StatefulWidget {
  const OutlineButton({
    required this.label,
    required this.onTap,
    this.icon,
    this.isSelected = false,
    super.key,
  });

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool isSelected;

  @override
  State<OutlineButton> createState() => _OutlineButtonState();
}

class _OutlineButtonState extends State<OutlineButton> {
  bool _isPressed = false;

  void _handleTapDown(TapDownDetails _) {
    setState(() => _isPressed = true);
  }

  void _handleTapUp(TapUpDetails _) {
    setState(() => _isPressed = false);
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
  }

  Future<void> _handleTap() async {
    if (widget.onTap == null) return;
    await HapticFeedback.lightImpact();
    widget.onTap!();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.label,
      child: GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        onTapCancel: _handleTapCancel,
        onTap: _handleTap,
        child: AnimatedScale(
          scale: _isPressed ? 0.96 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? ColorTokens.tangerine.withValues(alpha: 0.1)
                  : Colors.transparent,
              border: Border.all(
                color: ColorTokens.tangerine,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 13, horizontal: 28),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.icon != null) ...[
                    Icon(widget.icon, size: 18, color: ColorTokens.tangerine),
                    const Gap(8),
                  ],
                  Text(
                    widget.label,
                    style: const TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: ColorTokens.tangerine,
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
