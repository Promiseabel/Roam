import 'package:flutter/material.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Component-level theme overrides for Roam.
///
/// All component themes reference [ColorTokens] — never hardcoded hex.
abstract final class ComponentThemes {
  // ── Buttons ─────────────────────────────────────────────────────────────

  static ElevatedButtonThemeData elevatedButtonTheme() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 13),
        textStyle: const TextStyle(
          fontFamily: 'DMSans',
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        elevation: 0,
        backgroundColor: ColorTokens.roamViolet,
        foregroundColor: ColorTokens.cloudWhite,
      ),
    );
  }

  static OutlinedButtonThemeData outlinedButtonTheme() {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: const StadiumBorder(),
        side: const BorderSide(
          color: ColorTokens.roamViolet,
          width: 1.5,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 13),
        foregroundColor: ColorTokens.roamViolet,
        textStyle: const TextStyle(
          fontFamily: 'DMSans',
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static TextButtonThemeData textButtonTheme() {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 13),
        foregroundColor: ColorTokens.cloudWhite,
        backgroundColor: Colors.white.withValues(alpha: 0.07),
        textStyle: const TextStyle(
          fontFamily: 'DMSans',
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ── Card ────────────────────────────────────────────────────────────────

  static CardThemeData cardTheme() {
    return CardThemeData(
      color: ColorTokens.inkSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 0,
      margin: EdgeInsets.zero,
    );
  }

  // ── Bottom Sheet ────────────────────────────────────────────────────────

  static BottomSheetThemeData bottomSheetTheme() {
    return const BottomSheetThemeData(
      backgroundColor: ColorTokens.inkSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      dragHandleColor: ColorTokens.silver,
      dragHandleSize: Size(40, 4),
    );
  }

  // ── Chip ────────────────────────────────────────────────────────────────

  static ChipThemeData chipTheme() {
    return ChipThemeData(
      shape: const StadiumBorder(),
      side: BorderSide(
        color: ColorTokens.silver.withValues(alpha: 0.3),
      ),
      backgroundColor: Colors.transparent,
      selectedColor: ColorTokens.roamViolet.withValues(alpha: 0.1),
      labelStyle: const TextStyle(
        fontFamily: 'DMSans',
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }

  // ── Bottom Navigation Bar ───────────────────────────────────────────────

  static BottomNavigationBarThemeData bottomNavigationBarTheme() {
    return const BottomNavigationBarThemeData(
      elevation: 0,
      backgroundColor: ColorTokens.ink,
      selectedItemColor: ColorTokens.roamCoral,
      unselectedItemColor: ColorTokens.silver,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(
        fontFamily: 'DMSans',
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: 'DMSans',
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  // ── Input Decoration ────────────────────────────────────────────────────

  static InputDecorationTheme inputDecorationTheme() {
    return InputDecorationTheme(
      filled: true,
      fillColor: ColorTokens.inkSurface,
      hintStyle: const TextStyle(
        fontFamily: 'DMSans',
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: ColorTokens.silver,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: ColorTokens.silver.withValues(alpha: 0.3),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: ColorTokens.silver.withValues(alpha: 0.3),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: ColorTokens.roamViolet,
          width: 1.5,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  // ── AppBar ──────────────────────────────────────────────────────────────

  static AppBarTheme appBarTheme() {
    return const AppBarTheme(
      backgroundColor: ColorTokens.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'Syne',
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: ColorTokens.cloudWhite,
      ),
      iconTheme: IconThemeData(color: ColorTokens.cloudWhite),
    );
  }
}
