import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Persistent bottom navigation shell for the 4 main tabs.
///
/// Wraps a [StatefulNavigationShell] so each branch retains its own
/// navigation stack while the bottom bar persists across tab switches.
class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        key: const ValueKey('bottom_nav'),
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        type: BottomNavigationBarType.fixed,
        backgroundColor: ColorTokens.ink,
        selectedItemColor: ColorTokens.tangerine,
        unselectedItemColor: ColorTokens.silver,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.compass),
            label: 'Discover',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.activity),
            label: 'Waves',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.users),
            label: 'Collabs',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.user),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
