import 'package:flutter/material.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Brand gradient utilities for Roam.
///
/// The brand gradient flows: Violet -> Coral -> Mint at 135 degrees.
abstract final class BrandGradient {
  /// The brand gradient: 135 deg, Violet 0% -> Coral 60% -> Mint 100%.
  static const gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      ColorTokens.roamViolet,
      ColorTokens.roamCoral,
      ColorTokens.roamMint,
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
