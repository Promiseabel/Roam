import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/features/collabs/data/models/collab_model.dart';
import 'package:roam/features/collabs/presentation/widgets/collab_status_badge.dart';
import 'package:roam/features/collabs/presentation/widgets/time_remaining_badge.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/user_avatar.dart';

/// A card that displays a single collab in the collabs list.
///
/// Shows the partner's avatar, name, venue/time, and a status badge.
/// The left border color reflects the section: Mint (Now), jade (Planned),
/// tangerine (Pending within planned), Silver (Recent/Past).
class CollabCard extends StatefulWidget {
  const CollabCard({
    required this.collab,
    required this.currentUserId,
    this.onTap,
    this.section = CollabCardSection.planned,
    super.key,
  });

  final CollabModel collab;
  final String currentUserId;
  final VoidCallback? onTap;
  final CollabCardSection section;

  @override
  State<CollabCard> createState() => _CollabCardState();
}

/// Section context for collab card display.
enum CollabCardSection { now, planned, recent, past }

class _CollabCardState extends State<CollabCard> {
  bool _isPressed = false;

  String get _partnerName {
    if (widget.collab.proposerId == widget.currentUserId) {
      return widget.collab.recipientName;
    }
    return widget.collab.proposerName;
  }

  String? get _partnerPhotoUrl {
    if (widget.collab.proposerId == widget.currentUserId) {
      return widget.collab.recipientPhotoUrl;
    }
    return widget.collab.proposerPhotoUrl;
  }

  Color get _borderColor => switch (widget.section) {
        CollabCardSection.now => ColorTokens.roamMint,
        CollabCardSection.planned =>
          widget.collab.isPending ? ColorTokens.tangerine : ColorTokens.jade,
        CollabCardSection.recent => ColorTokens.silver.withValues(alpha: 0.3),
        CollabCardSection.past => ColorTokens.silver.withValues(alpha: 0.3),
      };

  String get _subtitle {
    final parts = <String>[];
    if (widget.collab.where.isNotEmpty) {
      parts.add(widget.collab.where);
    }
    if (widget.collab.when.isNotEmpty) {
      parts.add(widget.collab.when);
    }
    if (parts.isEmpty) {
      return _formatTimeAgo(widget.collab.createdAt);
    }
    return parts.join(' \u00B7 ');
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Collab with $_partnerName',
      child: GestureDetector(
        key: ValueKey('collab_card_${widget.collab.id}'),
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
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    UserAvatar(imageUrl: _partnerPhotoUrl),
                    const Gap(12),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _partnerName,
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
                          Row(
                            children: [
                              const Icon(
                                LucideIcons.mapPin,
                                size: 12,
                                color: ColorTokens.silver,
                              ),
                              const Gap(4),
                              Expanded(
                                child: Text(
                                  _subtitle,
                                  style: const TextStyle(
                                    fontFamily: 'DMSans',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                    color: ColorTokens.silver,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Gap(8),
                    CollabStatusBadge.fromStatus(widget.collab.status),
                  ],
                ),
                // Now section: show time remaining
                if (widget.section == CollabCardSection.now &&
                    widget.collab.expiresAt != null) ...[
                  const Gap(8),
                  Row(
                    children: [
                      TimeRemainingBadge(expiresAt: widget.collab.expiresAt!),
                      const Spacer(),
                      const _ChatHint(label: 'Chat \u00B7 Open \u2192'),
                    ],
                  ),
                ],
                // Active planned collabs: show chat hint
                if (widget.section == CollabCardSection.planned &&
                    widget.collab.isChatEnabled) ...[
                  const Gap(8),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _ChatHint(label: 'Chat \u00B7 Open \u2192'),
                    ],
                  ),
                ],
                // Recent section: show "Plan something" CTA
                if (widget.section == CollabCardSection.recent) ...[
                  const Gap(8),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _ChatHint(label: 'Plan something'),
                    ],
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

class _ChatHint extends StatelessWidget {
  const _ChatHint({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontFamily: 'DMSans',
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: ColorTokens.jade,
      ),
    );
  }
}

String _formatTimeAgo(DateTime createdAt) {
  final diff = DateTime.now().difference(createdAt);
  if (diff.inMinutes < 1) return 'just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  return '${diff.inDays}d ago';
}
