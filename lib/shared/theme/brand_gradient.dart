import 'package:flutter/material.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Brand gradient utilities for Roam.
///
/// The brand gradient flows: Tangerine -> Hot Pink -> Jade at 135 degrees.
abstract final class BrandGradient {
  /// The brand gradient: 135 deg, Tangerine 0% -> Hot Pink 60% -> Jade 100%.
  static const gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      ColorTokens.tangerine,
      ColorTokens.hotPink,
      ColorTokens.jade,
    ],
    stops: [0.0, 0.6, 1.0],
  );

  /// Wraps a [child] widget with a [ShaderMask] that applies the brand
  /// gradient. Typically used for gradient text.
  ///
  /// ```dart
  /// BrandGradient.gradientText(
  ///   child: Text('Roam', style: theme.textTheme.displayLarge),
  /// )
  /// ```
  static Widget gradientText({required Widget child}) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: child,
    );
  }
}
