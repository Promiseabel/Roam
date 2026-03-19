import 'package:flutter/material.dart';

import 'package:roam/shared/theme/brand_gradient.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// Animated progress bar shown at the top of each onboarding screen.
///
/// Takes [currentStep] (1-indexed) and [totalSteps] (default 4).
/// Brand gradient fill (Tangerine->HotPink->Jade) with Ink3 background.
class OnboardingProgressBar extends StatelessWidget {
  const OnboardingProgressBar({
    required this.currentStep,
    this.totalSteps = 4,
    super.key,
  });

  final int currentStep;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final progress = (currentStep / totalSteps).clamp(0.0, 1.0);

    return SizedBox(
      height: 4,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: Stack(
          children: [
            // Background track
            Container(color: ColorTokens.ink3),
            // Animated gradient fill
            AnimatedFractionallySizedBox(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              alignment: Alignment.centerLeft,
              widthFactor: progress,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: BrandGradient.gradient,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A [FractionallySizedBox] that animates its [widthFactor] changes.
class AnimatedFractionallySizedBox extends ImplicitlyAnimatedWidget {
  const AnimatedFractionallySizedBox({
    required this.widthFactor,
    required this.alignment,
    required this.child,
    required super.duration,
    super.curve,
    super.key,
  });

  final double widthFactor;
  final AlignmentGeometry alignment;
  final Widget child;

  @override
  AnimatedWidgetBaseState<AnimatedFractionallySizedBox> createState() =>
      _AnimatedFractionallySizedBoxState();
}

class _AnimatedFractionallySizedBoxState
    extends AnimatedWidgetBaseState<AnimatedFractionallySizedBox> {
  Tween<double>? _widthFactor;

  @override
  void forEachTween(TweenVisitor<dynamic> visitor) {
    _widthFactor = visitor(
      _widthFactor,
      widget.widthFactor,
      (dynamic value) => Tween<double>(begin: value as double),
    ) as Tween<double>?;
  }

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      alignment: widget.alignment,
      widthFactor: _widthFactor?.evaluate(animation) ?? widget.widthFactor,
      child: widget.child,
    );
  }
}
