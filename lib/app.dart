import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:roam/shared/theme/app_theme.dart';
import 'package:roam/shared/theme/brand_gradient.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// Root widget for the Roam application.
class RoamApp extends StatelessWidget {
  const RoamApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO(setup): Replace with MaterialApp.router + GoRouter.
    return MaterialApp(
      title: 'Roam',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: ThemeMode.dark,
      home: const _ThemePreview(),
    );
  }
}

/// Temporary preview screen to visually verify the Roam theme.
class _ThemePreview extends StatelessWidget {
  const _ThemePreview();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(48),
              // Brand gradient text
              BrandGradient.gradientText(
                child: Text('Roam', style: textTheme.displayLarge),
              ),
              const Gap(8),
              Text(
                'for all the people within reach',
                style: textTheme.bodyLarge?.copyWith(
                  color: ColorTokens.silver,
                ),
              ),
              const Gap(32),

              // Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Elevated Button'),
                ),
              ),
              const Gap(12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text('Outlined Button'),
                ),
              ),
              const Gap(12),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {},
                  child: const Text('Ghost Button'),
                ),
              ),
              const Gap(32),

              // Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Card Title', style: textTheme.titleLarge),
                      const Gap(8),
                      Text(
                        'This is a sample card with the Ink Surface '
                        'background and rounded corners.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: ColorTokens.silver,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Gap(32),

              // Chips
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    label: Text('Chill', style: textTheme.labelLarge),
                  ),
                  Chip(
                    label: Text('Social', style: textTheme.labelLarge),
                    backgroundColor:
                        ColorTokens.roamViolet.withValues(alpha: 0.1),
                    side: const BorderSide(
                      color: ColorTokens.roamViolet,
                      width: 1.5,
                    ),
                  ),
                  Chip(
                    label: Text('Working', style: textTheme.labelLarge),
                  ),
                ],
              ),
              const Gap(32),

              // Typography sample
              Text(
                'METADATA LABEL',
                style: textTheme.labelSmall?.copyWith(
                  color: ColorTokens.silver,
                ),
              ),
              const Gap(4),
              Text('Headline Medium', style: textTheme.headlineMedium),
            ],
          ),
        ),
      ),
    );
  }
}
