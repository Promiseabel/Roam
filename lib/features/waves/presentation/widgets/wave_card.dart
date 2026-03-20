import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/features/waves/data/models/wave_model.dart';
import 'package:roam/features/waves/presentation/widgets/wave_status_badge.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/user_avatar.dart';

/// A card that displays a single wave in the waves list.
///
/// Shows the other user's avatar, name, venue, time ago, and a status badge.
/// Mutual waves display a chevron hint for navigation to the mutual wave screen.
/// The card has a colored left border that reflects the wave status.
class WaveCard extends StatefulWidget {
  const WaveCard({
    required this.wave,
    required this.currentUserId,
    this.onTap,
    super.key,
  });

  final WaveModel wave;
  final String currentUserId;
  final VoidCallback? onTap;

  @override
  State<WaveCard> createState() => _WaveCardState();
}

class _WaveCardState extends State<WaveCard> {
  bool _isPressed = false;

  bool get _isCurrentUserSender => widget.wave.fromUserId == widget.currentUserId;

  String get _otherUserName =>
      _isCurrentUserSender ? widget.wave.toUserName : widget.wave.fromUserName;

  String? get _otherUserPhotoUrl =>
      _isCurrentUserSender ? widget.wave.toUserPhotoUrl : widget.wave.fromUserPhotoUrl;

  Color get _borderColor {
    if (widget.wave.isMutual) return ColorTokens.roamMint;
    if (!_isCurrentUserSender) return ColorTokens.roamCoral;
    return ColorTokens.silver.withValues(alpha: 0.3);
  }

  String get _semanticsLabel {
    if (widget.wave.isMutual) {
      return 'Mutual wave with $_otherUserName at ${widget.wave.venueName}';
    }
    if (!_isCurrentUserSender) {
      return '$_otherUserName waved at you at ${widget.wave.venueName}';
    }
    return 'You waved at $_otherUserName at ${widget.wave.venueName}';
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: _semanticsLabel,
      child: GestureDetector(
        key: ValueKey('wave_card_${widget.wave.id}'),
        onTap: widget.onTap,
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedScale(
          scale: _isPressed ? 0.98 : 1.0,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: Container(
            decoration: BoxDecoration(
              color: ColorTokens.inkSurface,
              borderRadius: BorderRadius.circular(16),
              border: Border(
                left: BorderSide(color: _borderColor, width: 3),
              ),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                UserAvatar(
                  radius: 22,
                  imageUrl: _otherUserPhotoUrl,
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _otherUserName,
                        style: const TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: ColorTokens.cloudWhite,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Gap(4),
                      Text(
                        '${widget.wave.venueName} \u00B7 ${_formatTimeAgo(widget.wave.createdAt)}',
                        style: const TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: ColorTokens.silver,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Gap(8),
                      WaveStatusBadge(
                        wave: widget.wave,
                        isCurrentUserSender: _isCurrentUserSender,
                      ),
                    ],
                  ),
                ),
                if (widget.wave.isMutual) ...[
                  const Gap(8),
                  const Icon(
                    LucideIcons.chevronRight,
                    size: 16,
                    color: ColorTokens.silver,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Formats a [DateTime] into a human-readable relative time string.
String _formatTimeAgo(DateTime createdAt) {
  final diff = DateTime.now().difference(createdAt);
  if (diff.inMinutes < 1) return 'just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  return '${diff.inDays}d ago';
}
