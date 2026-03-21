import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/features/collabs/logic/collab_badge_cubit.dart';
import 'package:roam/features/waves/logic/wave_badge_cubit.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// Persistent bottom navigation shell for the 4 main tabs.
///
/// Wraps a [StatefulNavigationShell] so each branch retains its own
/// navigation stack while the bottom bar persists across tab switches.
class AppShell extends StatefulWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late final WaveBadgeCubit _waveBadgeCubit;
  late final CollabBadgeCubit _collabBadgeCubit;

  @override
  void initState() {
    super.initState();
    _waveBadgeCubit = getIt<WaveBadgeCubit>()..start();
    _collabBadgeCubit = getIt<CollabBadgeCubit>()..start();
  }

  @override
  void dispose() {
    unawaited(_waveBadgeCubit.close());
    unawaited(_collabBadgeCubit.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<WaveBadgeCubit>.value(value: _waveBadgeCubit),
        BlocProvider<CollabBadgeCubit>.value(value: _collabBadgeCubit),
      ],
      child: Scaffold(
        body: widget.navigationShell,
        bottomNavigationBar: BottomNavigationBar(
          key: const ValueKey('bottom_nav'),
          currentIndex: widget.navigationShell.currentIndex,
          onTap: (index) => widget.navigationShell.goBranch(
            index,
            initialLocation: index == widget.navigationShell.currentIndex,
          ),
          type: BottomNavigationBarType.fixed,
          backgroundColor: ColorTokens.ink,
          selectedItemColor: ColorTokens.tangerine,
          unselectedItemColor: ColorTokens.silver,
          elevation: 0,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(LucideIcons.compass),
              label: 'Discover',
            ),
            BottomNavigationBarItem(
              icon: BlocBuilder<WaveBadgeCubit, int>(
                bloc: _waveBadgeCubit,
                builder: (context, count) {
                  if (count > 0) {
                    return Badge(
                      backgroundColor: ColorTokens.hotPink,
                      label: Text(count > 9 ? '9+' : count.toString()),
                      child: const Icon(LucideIcons.activity),
                    );
                  }
                  return const Icon(LucideIcons.activity);
                },
              ),
              label: 'Waves',
            ),
            BottomNavigationBarItem(
              icon: BlocBuilder<CollabBadgeCubit, int>(
                bloc: _collabBadgeCubit,
                builder: (context, count) {
                  if (count > 0) {
                    return Badge(
                      backgroundColor: ColorTokens.hotPink,
                      label: Text(count > 9 ? '9+' : count.toString()),
                      child: const Icon(LucideIcons.users),
                    );
                  }
                  return const Icon(LucideIcons.users);
                },
              ),
              label: 'Collabs',
            ),
            const BottomNavigationBarItem(
              icon: Icon(LucideIcons.user),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
