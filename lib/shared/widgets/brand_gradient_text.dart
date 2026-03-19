import 'package:flutter/material.dart';

import 'package:roam/shared/theme/brand_gradient.dart';

/// Applies the brand gradient as a shader mask to a child widget.
///
/// Typically wraps a [Text] widget to produce gradient-colored text.
class BrandGradientText extends StatelessWidget {
  const BrandGradientText({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BrandGradient.gradientText(child: child);
  }
}
