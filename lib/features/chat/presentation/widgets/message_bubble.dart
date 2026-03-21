import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

import 'package:roam/features/chat/data/models/message_model.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// A chat message bubble with two variants: mine (right) and theirs (left).
///
/// Mine: Coral gradient background, white text, right-aligned.
/// Theirs: Ink Surface background, Cloud White text, left-aligned.
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    required this.message,
    required this.isMine,
    super.key,
  });

  final MessageModel message;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final maxWidth = screenWidth * 0.75;

    final timeText = DateFormat.jm().format(message.sentAt);

    final bubble = Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: maxWidth),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isMine ? ColorTokens.roamCoral : ColorTokens.inkSurface,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMine ? 16 : 4),
            bottomRight: Radius.circular(isMine ? 4 : 16),
          ),
        ),
        child: Column(
          crossAxisAlignment:
              isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              message.text,
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: isMine ? Colors.white : ColorTokens.cloudWhite,
              ),
            ),
            const Gap(4),
            Text(
              timeText,
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 11,
                fontWeight: FontWeight.w400,
                color: isMine
                    ? Colors.white.withValues(alpha: 0.7)
                    : ColorTokens.silver,
              ),
            ),
          ],
        ),
      ),
    );

    // Sent animation: slideY + fadeIn
    if (isMine) {
      return bubble
          .animate()
          .slideY(begin: 0.2, duration: 200.ms, curve: Curves.easeOut)
          .fadeIn(duration: 200.ms);
    }

    // Received animation: slideX + fadeIn
    return bubble
        .animate()
        .slideX(begin: -0.1, duration: 200.ms, curve: Curves.easeOut)
        .fadeIn(duration: 200.ms);
  }
}
