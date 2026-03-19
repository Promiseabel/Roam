import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';

import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/theme/component_themes.dart';
import 'package:roam/shared/theme/text_theme.dart';

/// Application theme configuration using FlexColorScheme.
///
/// Dark-first per brand guidelines. Light theme is an adaptation.
abstract final class AppTheme {
  /// Dark theme — primary experience per brand guidelines.
  static ThemeData darkTheme() {
    final base = FlexThemeData.dark(
      colors: const FlexSchemeColor(
        primary: ColorTokens.tangerine,
        primaryContainer: ColorTokens.tangerineContainer,
        secondary: ColorTokens.hotPink,
        secondaryContainer: ColorTokens.hotPinkContainer,
        tertiary: ColorTokens.jade,
        tertiaryContainer: ColorTokens.jadeContainer,
      ),
      surface: ColorTokens.ink,
      onSurface: ColorTokens.cloudWhite,
      scaffoldBackground: ColorTokens.ink,
      appBarBackground: ColorTokens.ink,
      tabBarStyle: FlexTabBarStyle.forBackground,
      subThemesData: const FlexSubThemesData(
        interactionEffects: true,
        // Disable color blending — use brand colors exactly as defined.
        blendOnColors: false, // ignore: avoid_redundant_argument_values

        inputDecoratorRadius: 12,
        inputDecoratorBorderType: FlexInputBorderType.outline,
        chipRadius: 100,
        cardRadius: 16,
        dialogRadius: 24,
        bottomSheetRadius: 24,
        bottomNavigationBarElevation: 0,
      ),
      fontFamily: 'DMSans',
      textTheme: AppTextTheme.textTheme,
      primaryTextTheme: AppTextTheme.textTheme,
    );

    return base.copyWith(
      elevatedButtonTheme: ComponentThemes.elevatedButtonTheme(),
      outlinedButtonTheme: ComponentThemes.outlinedButtonTheme(),
      textButtonTheme: ComponentThemes.textButtonTheme(),
      cardTheme: ComponentThemes.cardTheme(),
      bottomSheetTheme: ComponentThemes.bottomSheetTheme(),
      chipTheme: ComponentThemes.chipTheme(),
      bottomNavigationBarTheme: ComponentThemes.bottomNavigationBarTheme(),
      inputDecorationTheme: ComponentThemes.inputDecorationTheme(),
      appBarTheme: ComponentThemes.appBarTheme(),
    );
  }

  /// Light theme — warm cream adaptation.
  static ThemeData lightTheme() {
    final base = FlexThemeData.light(
      colors: const FlexSchemeColor(
        primary: ColorTokens.tangerine,
        primaryContainer: ColorTokens.tangerineContainerLight,
        secondary: ColorTokens.hotPink,
        secondaryContainer: ColorTokens.hotPinkContainerLight,
        tertiary: ColorTokens.jade,
        tertiaryContainer: ColorTokens.jadeContainerLight,
      ),
      surface: ColorTokens.cloudWhite,
      scaffoldBackground: ColorTokens.warmCream,
      appBarBackground: ColorTokens.warmCream,
      subThemesData: const FlexSubThemesData(
        interactionEffects: true,
        // Disable color blending — use brand colors exactly as defined.
        blendOnColors: false, // ignore: avoid_redundant_argument_values
        inputDecoratorRadius: 12,
        inputDecoratorBorderType: FlexInputBorderType.outline,
        chipRadius: 100,
        cardRadius: 16,
        dialogRadius: 24,
        bottomSheetRadius: 24,
        bottomNavigationBarElevation: 0,
      ),
      fontFamily: 'DMSans',
      textTheme: AppTextTheme.textTheme,
      primaryTextTheme: AppTextTheme.textTheme,
    );

    return base.copyWith(
      elevatedButtonTheme: ComponentThemes.elevatedButtonTheme(),
      outlinedButtonTheme: ComponentThemes.outlinedButtonTheme(),
      textButtonTheme: ComponentThemes.textButtonTheme(),
      cardTheme: ComponentThemes.cardTheme(isLight: true),
      bottomSheetTheme: ComponentThemes.bottomSheetTheme(isLight: true),
      chipTheme: ComponentThemes.chipTheme(),
      bottomNavigationBarTheme:
          ComponentThemes.bottomNavigationBarTheme(isLight: true),
      inputDecorationTheme: ComponentThemes.inputDecorationTheme(isLight: true),
      appBarTheme: ComponentThemes.appBarTheme(isLight: true),
    );
  }
}
