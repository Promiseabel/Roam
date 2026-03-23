import 'package:flutter/material.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// A map pin showing a vibe emoji with an optional check-in count badge.
///
/// Uses tangerine for the count badge by default, or hotPink when
/// [isEvent] is true.
class VenuePin extends StatelessWidget {
  const VenuePin({
    required this.vibeEmoji,
    this.checkInCount = 0,
    this.isEvent = false,
    super.key,
  });

  final String vibeEmoji;
  final int checkInCount;
  final bool isEvent;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: isEvent
          ? 'Event pin, $checkInCount people'
          : 'Venue pin, $checkInCount checked in',
      child: SizedBox(
        width: 56,
        height: 56,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Center(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: ColorTokens.inkSurface,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isEvent
                        ? ColorTokens.hotPink
                        : ColorTokens.tangerine,
                    width: 2,
                  ),
                ),
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: Center(
                    child: Text(
                      vibeEmoji,
                      style: const TextStyle(fontSize: 22),
                    ),
                  ),
                ),
              ),
            ),
            if (checkInCount > 0)
              Positioned(
                top: -2,
                right: -2,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color:
                        isEvent ? ColorTokens.hotPink : ColorTokens.tangerine,
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: Center(
                      child: Text(
                        checkInCount > 99 ? '99+' : '$checkInCount',
                        style: const TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: ColorTokens.cloudWhite,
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
