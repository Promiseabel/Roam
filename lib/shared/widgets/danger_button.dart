import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// A pill-shaped danger button with hotPink border and background tint.
///
/// Features press-down scale animation (0.96) and haptic feedback.
class DangerButton extends StatefulWidget {
  const DangerButton({
    required this.label,
    required this.onTap,
    super.key,
  });

  final String label;
  final VoidCallback? onTap;

  @override
  State<DangerButton> createState() => _DangerButtonState();
}

class _DangerButtonState extends State<DangerButton> {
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
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: ColorTokens.hotPink.withValues(alpha: 0.15),
                border: Border.all(
                  color: ColorTokens.hotPink,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 13, horizontal: 28),
                child: Text(
                  widget.label,
                  style: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: ColorTokens.hotPink,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
