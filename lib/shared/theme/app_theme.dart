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
        primary: ColorTokens.roamViolet,
        primaryContainer: ColorTokens.violetContainer,
        secondary: ColorTokens.roamCoral,
        secondaryContainer: ColorTokens.coralContainer,
        tertiary: ColorTokens.roamMint,
        tertiaryContainer: ColorTokens.mintContainer,
      ),
      surface: ColorTokens.ink,
      onSurface: ColorTokens.cloudWhite,
      scaffoldBackground: ColorTokens.ink,
      appBarBackground: ColorTokens.ink,
      tabBarStyle: FlexTabBarStyle.forBackground,
      subThemesData: const FlexSubThemesData(
        interactionEffects: true,
        blendOnLevel: 10,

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
        primary: ColorTokens.roamViolet,
        primaryContainer: ColorTokens.violetContainerLight,
        secondary: ColorTokens.roamCoral,
        secondaryContainer: ColorTokens.coralContainerLight,
        tertiary: ColorTokens.roamMint,
        tertiaryContainer: ColorTokens.mintContainerLight,
      ),
      surface: ColorTokens.cloudWhite,
      scaffoldBackground: ColorTokens.warmCream,
      appBarBackground: ColorTokens.warmCream,
      subThemesData: const FlexSubThemesData(
        interactionEffects: true,
        blendOnLevel: 10,
        inputDecoratorRadius: 12,
        inputDecoratorBorderType: FlexInputBorderType.outline,
        chipRadius: 100,
        cardRadius: 16,
        dialogRadius: 24,
        bottomSheetRadius: 24,
      ),
      fontFamily: 'DMSans',
      textTheme: AppTextTheme.textTheme,
      primaryTextTheme: AppTextTheme.textTheme,
    );

    return base;
  }
}
