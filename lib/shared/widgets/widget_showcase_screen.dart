import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/core/enums/vibe_type.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/brand_gradient_button.dart';
import 'package:roam/shared/widgets/brand_gradient_text.dart';
import 'package:roam/shared/widgets/danger_button.dart';
import 'package:roam/shared/widgets/empty_state.dart';
import 'package:roam/shared/widgets/ghost_button.dart';
import 'package:roam/shared/widgets/loading_overlay.dart';
import 'package:roam/shared/widgets/outline_button.dart';
import 'package:roam/shared/widgets/section_header.dart';
import 'package:roam/shared/widgets/user_avatar.dart';
import 'package:roam/shared/widgets/user_row.dart';
import 'package:roam/shared/widgets/venue_pin.dart';
import 'package:roam/shared/widgets/vibe_chip.dart';
import 'package:roam/shared/widgets/vibe_picker.dart';

/// Debug-only showcase screen for visual verification of all shared widgets.
class WidgetShowcaseScreen extends StatefulWidget {
  const WidgetShowcaseScreen({super.key});

  @override
  State<WidgetShowcaseScreen> createState() => _WidgetShowcaseScreenState();
}

class _WidgetShowcaseScreenState extends State<WidgetShowcaseScreen> {
  final Set<VibeType> _selectedVibes = {VibeType.chill, VibeType.social};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorTokens.ink,
      appBar: AppBar(title: const Text('Widget Showcase')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Gradient Text ──
          const SectionHeader(label: 'gradient text'),
          const Gap(8),
          const BrandGradientText(
            child: Text(
              'Roam',
              style: TextStyle(
                fontFamily: 'Syne',
                fontSize: 32,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const Gap(24),

          // ── Buttons ──
          const SectionHeader(label: 'buttons'),
          const Gap(8),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              BrandGradientButton(
                label: 'Wave',
                icon: LucideIcons.activity,
                onTap: () {},
              ),
              BrandGradientButton(
                label: 'Loading...',
                isLoading: true,
                onTap: () {},
              ),
              OutlineButton(label: 'Outline', onTap: () {}),
              OutlineButton(
                label: 'Selected',
                isSelected: true,
                onTap: () {},
              ),
              GhostButton(label: 'Ghost', onTap: () {}),
              DangerButton(label: 'Danger', onTap: () {}),
            ],
          ),
          const Gap(24),

          // ── User Avatar ──
          const SectionHeader(label: 'user avatar'),
          const Gap(8),
          const Row(
            children: [
              UserAvatar(radius: 16),
              Gap(12),
              UserAvatar(),
              Gap(12),
              UserAvatar(
                radius: 24,
                borderColor: ColorTokens.tangerine,
                borderWidth: 2,
              ),
              Gap(12),
              UserAvatar(
                radius: 24,
                borderColor: ColorTokens.jade,
                borderWidth: 2,
              ),
            ],
          ),
          const Gap(24),

          // ── User Row ──
          const SectionHeader(label: 'user row'),
          const Gap(8),
          UserRow(
            name: 'Amara',
            subtitle: 'Chill · 5 min ago',
            trailing: OutlineButton(
              label: 'Wave',
              onTap: () {},
            ),
          ),
          const UserRow(
            name: 'Jordan',
            subtitle: 'Social · Just now',
            trailing: Icon(
              LucideIcons.check,
              color: ColorTokens.jade,
            ),
          ),
          const Gap(24),

          // ── Vibe Chips ──
          const SectionHeader(label: 'vibe chips'),
          const Gap(8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: VibeType.values.map((vibe) {
              return VibeChip(
                vibe: vibe,
                isSelected: _selectedVibes.contains(vibe),
                onTap: () {
                  setState(() {
                    if (_selectedVibes.contains(vibe)) {
                      _selectedVibes.remove(vibe);
                    } else {
                      _selectedVibes.add(vibe);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const Gap(24),

          // ── Vibe Picker ──
          const SectionHeader(label: 'vibe picker'),
          const Gap(8),
          VibePicker(
            vibes: VibeType.values,
            selectedVibes: _selectedVibes,
            onVibeToggled: (vibe) {
              setState(() {
                if (_selectedVibes.contains(vibe)) {
                  _selectedVibes.remove(vibe);
                } else {
                  _selectedVibes.add(vibe);
                }
              });
            },
          ),
          const Gap(24),

          // ── Venue Pins ──
          const SectionHeader(label: 'venue pins'),
          const Gap(8),
          const Row(
            children: [
              VenuePin(vibeEmoji: '☕', checkInCount: 3),
              Gap(16),
              VenuePin(vibeEmoji: '🎵', checkInCount: 12),
              Gap(16),
              VenuePin(vibeEmoji: '🎉', checkInCount: 120, isEvent: true),
              Gap(16),
              VenuePin(vibeEmoji: '📚'),
            ],
          ),
          const Gap(24),

          // ── Section Header ──
          const SectionHeader(label: 'section headers'),
          const Gap(8),
          const SectionHeader(label: 'incoming waves'),
          const SectionHeader(label: 'sent waves'),
          const Gap(24),

          // ── Empty State ──
          const SectionHeader(label: 'empty state'),
          const Gap(8),
          SizedBox(
            height: 200,
            child: EmptyState(
              icon: LucideIcons.activity,
              message: 'No waves yet. Check in to a venue\nand start waving!',
              buttonLabel: 'Explore',
              onButtonTap: () {},
            ),
          ),
          const Gap(24),

          // ── Loading Overlay ──
          const SectionHeader(label: 'loading overlay'),
          const Gap(8),
          SizedBox(
            height: 160,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: const Stack(
                children: [
                  Center(
                    child: Text(
                      'Content behind overlay',
                      style: TextStyle(color: ColorTokens.cloudWhite),
                    ),
                  ),
                  LoadingOverlay(message: 'Sending wave...'),
                ],
              ),
            ),
          ),
          const Gap(48),
        ],
      ),
    );
  }
}
