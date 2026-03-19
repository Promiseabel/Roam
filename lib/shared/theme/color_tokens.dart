import 'package:flutter/material.dart';

/// Semantic color tokens for the Roam brand.
///
/// All colors reference the authoritative brand guidelines.
/// Never use hardcoded hex values in widgets — always reference [ColorTokens].
abstract final class ColorTokens {
  // ── Primary brand colors ──────────────────────────────────────────────────

  /// Primary brand accent — icons, outlines, interactive elements.
  static const roamViolet = Color(0xFF6C3EFF);

  /// Danger, emphasis, alerts, CTAs.
  static const roamCoral = Color(0xFFFF5C5C);

  /// Success, active states, confirmations.
  static const roamMint = Color(0xFF3EFFD0);

  // ── Container variants ────────────────────────────────────────────────────

  static const violetContainer = Color(0xFF4A2ABF);
  static const violetContainerLight = Color(0xFFE8E0FF);

  static const coralContainer = Color(0xFFCC4A4A);
  static const coralContainerLight = Color(0xFFFFE0E0);

  static const mintContainer = Color(0xFF2ABFA0);
  static const mintContainerLight = Color(0xFFE0FFF5);

  // ── Surface colors (dark theme) ───────────────────────────────────────────

  /// Primary dark background.
  static const ink = Color(0xFF0B0C14);

  /// Cards, elevated surfaces.
  static const inkSurface = Color(0xFF12141F);

  /// Secondary surface, modal backgrounds.
  static const ink3 = Color(0xFF1C1E2E);

  // ── Text colors ───────────────────────────────────────────────────────────

  /// Secondary text, labels, metadata.
  static const silver = Color(0xFFA3A8C3);

  /// Primary text on dark backgrounds.
  static const cloudWhite = Color(0xFFF4F5FF);

  // ── Light theme surfaces ──────────────────────────────────────────────────

  /// Light theme scaffold background (warm cream from prototype).
  static const warmCream = Color(0xFFFAF7F2);
}
