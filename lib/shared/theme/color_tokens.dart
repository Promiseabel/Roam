import 'package:flutter/material.dart';

/// Semantic color tokens for the Roam brand.
///
/// All colors reference the authoritative brand guidelines.
/// Never use hardcoded hex values in widgets — always reference [ColorTokens].
abstract final class ColorTokens {
  // ── Primary brand colors (BRD authoritative) ────────────────────────────

  /// Primary brand color — CTAs, icons, interactive elements.
  static const tangerine = Color(0xFFFF5C35);

  /// Events accent color.
  static const hotPink = Color(0xFFFF3D8A);

  /// Collabs accent color, success states.
  static const jade = Color(0xFF00C896);

  /// Wave accent — received/sent waves, emphasis.
  static const roamCoral = Color(0xFFFF5C5C);

  /// Wave accent — mutual waves, success, confirmations.
  static const roamMint = Color(0xFF3EFFD0);

  // ── Container variants ────────────────────────────────────────────────────

  static const tangerineContainer = Color(0xFFCC4A2A);
  static const tangerineContainerLight = Color(0xFFFFE4DE);

  static const hotPinkContainer = Color(0xFFCC316E);
  static const hotPinkContainerLight = Color(0xFFFFE0ED);

  static const jadeContainer = Color(0xFF009E76);
  static const jadeContainerLight = Color(0xFFE0FFF2);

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
