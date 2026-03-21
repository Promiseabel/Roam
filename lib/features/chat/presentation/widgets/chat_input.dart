import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Chat input bar with a text field and send button.
///
/// When [isReadOnly] is true, the entire input is greyed out and disabled.
class ChatInput extends StatefulWidget {
  const ChatInput({
    required this.onSend,
    this.onChanged,
    this.isReadOnly = false,
    this.isSending = false,
    super.key,
  });

  final ValueChanged<String> onSend;
  final ValueChanged<String>? onChanged;
  final bool isReadOnly;
  final bool isSending;

  @override
  State<ChatInput> createState() => _ChatInputState();
}

class _ChatInputState extends State<ChatInput> {
  final _controller = TextEditingController();
  bool _hasText = false;
  bool _isPressed = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSend() {
    final text = _controller.text.trim();
    if (text.isEmpty || widget.isReadOnly || widget.isSending) return;

    unawaited(HapticFeedback.lightImpact());
    widget.onSend(text);
    _controller.clear();
    setState(() => _hasText = false);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        decoration: const BoxDecoration(
          color: ColorTokens.ink,
          border: Border(
            top: BorderSide(
              color: ColorTokens.ink3,
            ),
          ),
        ),
        child: Row(
          children: [
            // Text field
            Expanded(
              child: SizedBox(
                height: 48,
                child: TextField(
                  controller: _controller,
                  enabled: !widget.isReadOnly,
                  maxLength: 2000,
                  textCapitalization: TextCapitalization.sentences,
                  style: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ColorTokens.cloudWhite,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Say something...',
                    hintStyle: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: widget.isReadOnly
                          ? ColorTokens.silver.withValues(alpha: 0.5)
                          : ColorTokens.silver,
                    ),
                    counterText: '',
                    filled: true,
                    fillColor: widget.isReadOnly
                        ? ColorTokens.inkSurface.withValues(alpha: 0.5)
                        : ColorTokens.inkSurface,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: const BorderSide(
                        color: ColorTokens.tangerine,
                        width: 1.5,
                      ),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() => _hasText = value.trim().isNotEmpty);
                    widget.onChanged?.call(value);
                  },
                  onSubmitted: (_) => _handleSend(),
                ),
              ),
            ),
            const Gap(8),
            // Send button
            GestureDetector(
              onTapDown: (_) => setState(() => _isPressed = true),
              onTapUp: (_) {
                setState(() => _isPressed = false);
                _handleSend();
              },
              onTapCancel: () => setState(() => _isPressed = false),
              child: AnimatedScale(
                scale: _isPressed ? 0.96 : 1.0,
                duration: const Duration(milliseconds: 100),
                child: AnimatedOpacity(
                  opacity: (_hasText && !widget.isReadOnly) ? 1.0 : 0.4,
                  duration: const Duration(milliseconds: 150),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: ColorTokens.roamCoral,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Icon(
                        LucideIcons.send,
                        size: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
