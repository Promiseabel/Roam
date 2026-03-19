import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Six-digit OTP input with individual digit boxes.
///
/// Auto-advances focus between digits. Calls [onCompleted] when all
/// 6 digits are entered. Supports backspace to go to previous digit.
class OtpInput extends StatefulWidget {
  const OtpInput({
    required this.onCompleted,
    this.enabled = true,
    super.key,
  });

  /// Called with the 6-digit OTP string when all digits are entered.
  final ValueChanged<String> onCompleted;

  /// Whether the input is enabled.
  final bool enabled;

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  static const _digitCount = 6;

  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(_digitCount, (_) => TextEditingController());
    _focusNodes = List.generate(_digitCount, (_) => FocusNode());

    // Auto-focus first digit
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.enabled) {
        _focusNodes[0].requestFocus();
      }
    });
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _otpValue => _controllers.map((c) => c.text).join();

  void _onDigitChanged(int index, String value) {
    if (value.length > 1) {
      // Handle paste: distribute digits across boxes
      final digits = value.replaceAll(RegExp('[^0-9]'), '');
      for (var i = 0; i < _digitCount && i < digits.length; i++) {
        _controllers[i].text = digits[i];
      }
      final lastFilledIndex =
          (digits.length - 1).clamp(0, _digitCount - 1);
      if (digits.length >= _digitCount) {
        _focusNodes[lastFilledIndex].unfocus();
        widget.onCompleted(_otpValue);
      } else {
        _focusNodes[(lastFilledIndex + 1).clamp(0, _digitCount - 1)]
            .requestFocus();
      }
      setState(() {});
      return;
    }

    if (value.isNotEmpty) {
      // Move to next digit
      if (index < _digitCount - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        // Last digit entered — submit
        _focusNodes[index].unfocus();
        widget.onCompleted(_otpValue);
      }
    }
    setState(() {});
  }

  void _onKeyEvent(int index, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        _controllers[index].text.isEmpty &&
        index > 0) {
      _controllers[index - 1].clear();
      _focusNodes[index - 1].requestFocus();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Verification code input',
      child: Row(
        key: const ValueKey('otp_input'),
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(_digitCount, (index) {
          final hasValue = _controllers[index].text.isNotEmpty;
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (index > 0) const Gap(8),
              _DigitBox(
                controller: _controllers[index],
                focusNode: _focusNodes[index],
                enabled: widget.enabled,
                hasValue: hasValue,
                onChanged: (value) => _onDigitChanged(index, value),
                onKeyEvent: (event) => _onKeyEvent(index, event),
              )
                  .animate(delay: Duration(milliseconds: 50 * index))
                  .fadeIn(duration: 200.ms)
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1, 1),
                    duration: 200.ms,
                    curve: Curves.easeOut,
                  ),
            ],
          );
        }),
      ),
    );
  }
}

class _DigitBox extends StatefulWidget {
  const _DigitBox({
    required this.controller,
    required this.focusNode,
    required this.enabled,
    required this.hasValue,
    required this.onChanged,
    required this.onKeyEvent,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool enabled;
  final bool hasValue;
  final ValueChanged<String> onChanged;
  final ValueChanged<KeyEvent> onKeyEvent;

  @override
  State<_DigitBox> createState() => _DigitBoxState();
}

class _DigitBoxState extends State<_DigitBox> {
  late final FocusNode _keyListenerFocusNode;

  @override
  void initState() {
    super.initState();
    _keyListenerFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _keyListenerFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 56,
      child: KeyboardListener(
        focusNode: _keyListenerFocusNode,
        onKeyEvent: widget.onKeyEvent,
        child: TextField(
          controller: widget.controller,
          focusNode: widget.focusNode,
          enabled: widget.enabled,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          textAlign: TextAlign.center,
          maxLength: 1,
          style: const TextStyle(
            fontFamily: 'DMSans',
            fontSize: 24,
            fontWeight: FontWeight.w500,
            color: ColorTokens.cloudWhite,
          ),
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          decoration: InputDecoration(
            counterText: '',
            filled: true,
            fillColor: ColorTokens.inkSurface,
            contentPadding: const EdgeInsets.symmetric(vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: ColorTokens.silver.withValues(alpha: 0.3),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: widget.hasValue
                    ? ColorTokens.tangerine.withValues(alpha: 0.5)
                    : ColorTokens.silver.withValues(alpha: 0.3),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: ColorTokens.tangerine,
                width: 1.5,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: ColorTokens.silver.withValues(alpha: 0.15),
              ),
            ),
          ),
          onChanged: widget.onChanged,
        ),
      ),
    );
  }
}
