import 'package:flutter/material.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Typography scale for Roam.
///
/// - **Syne**: Display & headline styles (ExtraBold 800, Bold 700, SemiBold 600)
/// - **DM Sans**: Body, title, and label styles (Regular 400, Medium 500, SemiBold 600)
/// - **Space Mono**: Metadata labels, timestamps, tags (Regular 400)
///
/// All fonts are bundled locally in assets/fonts/.
abstract final class AppTextTheme {
  static TextTheme get textTheme => const TextTheme(
        // ── Syne — Display ────────────────────────────────────────────────
        displayLarge: TextStyle(
          fontFamily: 'Syne',
          fontSize: 32,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
          color: ColorTokens.cloudWhite,
        ),
        displayMedium: TextStyle(
          fontFamily: 'Syne',
          fontSize: 28,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.25,
          color: ColorTokens.cloudWhite,
        ),
        displaySmall: TextStyle(
          fontFamily: 'Syne',
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: ColorTokens.cloudWhite,
        ),

        // ── Syne — Headlines ──────────────────────────────────────────────
        headlineLarge: TextStyle(
          fontFamily: 'Syne',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: ColorTokens.cloudWhite,
        ),
        headlineMedium: TextStyle(
          fontFamily: 'Syne',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: ColorTokens.cloudWhite,
        ),
        headlineSmall: TextStyle(
          fontFamily: 'Syne',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: ColorTokens.cloudWhite,
        ),

        // ── DM Sans — Titles ──────────────────────────────────────────────
        titleLarge: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: ColorTokens.cloudWhite,
        ),
        titleMedium: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: ColorTokens.cloudWhite,
        ),
        titleSmall: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: ColorTokens.cloudWhite,
        ),

        // ── DM Sans — Body ────────────────────────────────────────────────
        bodyLarge: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: ColorTokens.cloudWhite,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: ColorTokens.cloudWhite,
        ),
        bodySmall: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: ColorTokens.cloudWhite,
        ),

        // ── DM Sans — Labels (Large/Medium) ──────────────────────────────
        labelLarge: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: ColorTokens.cloudWhite,
        ),
        labelMedium: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: ColorTokens.cloudWhite,
        ),

        // ── Space Mono — Metadata, timestamps, tags ──────────────────────
        labelSmall: TextStyle(
          fontFamily: 'SpaceMono',
          fontSize: 11,
          fontWeight: FontWeight.w400,
          letterSpacing: 1,
          color: ColorTokens.cloudWhite,
        ),
      );
}
