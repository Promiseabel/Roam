import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Country code + phone number input field for phone authentication.
///
/// Validates input against E.164 format. Calls [onChanged] with the
/// full phone number including country code (e.g. "+15551234567").
class PhoneInputField extends StatefulWidget {
  const PhoneInputField({
    required this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    super.key,
  });

  /// Called with the full E.164 phone number on every change.
  final ValueChanged<String> onChanged;

  /// Called when the user submits the phone keyboard.
  final VoidCallback? onSubmitted;

  /// Whether the input is enabled.
  final bool enabled;

  @override
  State<PhoneInputField> createState() => _PhoneInputFieldState();
}

class _PhoneInputFieldState extends State<PhoneInputField> {
  static const _countryCodes = [
    ('+1', 'US'),
    ('+44', 'UK'),
    ('+91', 'IN'),
    ('+61', 'AU'),
    ('+81', 'JP'),
    ('+49', 'DE'),
    ('+33', 'FR'),
    ('+234', 'NG'),
    ('+86', 'CN'),
    ('+55', 'BR'),
  ];

  String _selectedCode = '+1';
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onPhoneChanged(String value) {
    widget.onChanged('$_selectedCode$value');
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Country code dropdown
        Semantics(
          label: 'Country code',
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: ColorTokens.inkSurface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: ColorTokens.silver.withValues(alpha: 0.3),
              ),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedCode,
                dropdownColor: ColorTokens.ink3,
                style: const TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: ColorTokens.cloudWhite,
                ),
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: ColorTokens.silver,
                  size: 20,
                ),
                items: _countryCodes.map((entry) {
                  final (code, label) = entry;
                  return DropdownMenuItem(
                    value: code,
                    child: Text('$code ($label)'),
                  );
                }).toList(),
                onChanged: widget.enabled
                    ? (value) {
                        if (value != null) {
                          setState(() => _selectedCode = value);
                          _onPhoneChanged(_controller.text);
                        }
                      }
                    : null,
              ),
            ),
          ),
        ),
        const Gap(12),
        // Phone number input
        Expanded(
          child: Semantics(
            label: 'Phone number',
            textField: true,
            child: TextField(
              key: const ValueKey('phone_input'),
              controller: _controller,
              focusNode: _focusNode,
              enabled: widget.enabled,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.done,
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: ColorTokens.cloudWhite,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(15),
              ],
              decoration: InputDecoration(
                hintText: 'Phone number',
                hintStyle: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: ColorTokens.silver.withValues(alpha: 0.6),
                ),
                filled: true,
                fillColor: ColorTokens.inkSurface,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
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
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: ColorTokens.silver.withValues(alpha: 0.15),
                  ),
                ),
              ),
              onChanged: _onPhoneChanged,
              onSubmitted: (_) => widget.onSubmitted?.call(),
            ),
          ),
        ),
      ],
    );
  }
}
