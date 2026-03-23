import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// In-app notification banner shown at the top of the screen.
///
/// Slides down from the top with a gradient background, auto-dismisses
/// after 4 seconds, and supports tap-to-navigate.
class NotificationBanner {
  NotificationBanner._();

  static OverlayEntry? _currentEntry;
  static Timer? _dismissTimer;

  /// Shows a notification banner overlay.
  static void show(
    BuildContext context, {
    required String title,
    required String body,
    VoidCallback? onTap,
  }) {
    // Dismiss any existing banner first.
    dismiss();

    final overlay = Overlay.of(context);

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => _BannerContent(
        title: title,
        body: body,
        onTap: () {
          dismiss();
          onTap?.call();
        },
        onDismiss: dismiss,
      ),
    );

    _currentEntry = entry;
    overlay.insert(entry);

    // Auto-dismiss after 4 seconds.
    _dismissTimer = Timer(const Duration(seconds: 4), dismiss);
  }

  /// Dismisses the current banner if one is showing.
  static void dismiss() {
    _dismissTimer?.cancel();
    _dismissTimer = null;
    _currentEntry?.remove();
    _currentEntry = null;
  }
}

class _BannerContent extends StatelessWidget {
  const _BannerContent({
    required this.title,
    required this.body,
    required this.onTap,
    required this.onDismiss,
  });

  final String title;
  final String body;
  final VoidCallback onTap;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: GestureDetector(
        onTap: onTap,
        onVerticalDragEnd: (details) {
          // Swipe up to dismiss.
          if (details.primaryVelocity != null &&
              details.primaryVelocity! < 0) {
            onDismiss();
          }
        },
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.only(
              top: mediaQuery.padding.top + 8,
              left: 16,
              right: 16,
              bottom: 16,
            ),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [ColorTokens.hotPink, ColorTokens.tangerine],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              boxShadow: [
                BoxShadow(
                  color: ColorTokens.ink.withValues(alpha: 0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(
                  LucideIcons.bell,
                  color: ColorTokens.cloudWhite,
                  size: 22,
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (title.isNotEmpty)
                        Text(
                          title,
                          style: const TextStyle(
                            fontFamily: 'DMSans',
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: ColorTokens.cloudWhite,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      if (body.isNotEmpty)
                        Text(
                          body,
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 13,
                            color:
                                ColorTokens.cloudWhite.withValues(alpha: 0.8),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      )
          .animate()
          .slideY(begin: -1, end: 0, duration: 300.ms, curve: Curves.easeOut),
    );
  }
}
