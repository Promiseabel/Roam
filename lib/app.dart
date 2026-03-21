import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roam/features/chat/presentation/screens/chat_screen.dart';
import 'package:roam/features/collabs/presentation/screens/call_screen.dart';
import 'package:roam/features/collabs/presentation/screens/collab_confirmed_screen.dart';
import 'package:roam/features/collabs/presentation/screens/collab_incoming_screen.dart';
import 'package:roam/features/collabs/presentation/screens/collabs_list_screen.dart';
import 'package:roam/features/collabs/presentation/screens/plan_something_screen.dart';
import 'package:roam/features/discover/presentation/screens/discover_screen.dart';
import 'package:roam/features/events/presentation/screens/event_detail_screen.dart';
import 'package:roam/features/notifications/presentation/screens/notification_settings_screen.dart';
import 'package:roam/features/onboarding/logic/auth_cubit.dart';
import 'package:roam/features/onboarding/logic/auth_state.dart';
import 'package:roam/features/onboarding/logic/onboarding_cubit.dart';
import 'package:roam/features/onboarding/presentation/screens/name_photo_screen.dart';
import 'package:roam/features/onboarding/presentation/screens/permissions_screen.dart';
import 'package:roam/features/onboarding/presentation/screens/phone_auth_screen.dart';
import 'package:roam/features/onboarding/presentation/screens/vibe_selection_screen.dart';
import 'package:roam/features/privacy/presentation/screens/blocked_users_screen.dart';
import 'package:roam/features/privacy/presentation/screens/privacy_screen.dart';
import 'package:roam/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:roam/features/profile/presentation/screens/profile_screen.dart';
import 'package:roam/features/venue/presentation/screens/venue_detail_screen.dart';
import 'package:roam/features/waves/presentation/screens/mutual_wave_screen.dart';
import 'package:roam/features/waves/presentation/screens/wave_sent_screen.dart';
import 'package:roam/features/waves/presentation/screens/waves_list_screen.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/theme/app_theme.dart';
import 'package:roam/shared/widgets/app_shell.dart';
import 'package:roam/shared/widgets/widget_showcase_screen.dart';

// ── Navigator keys ──────────────────────────────────────────────────────────

/// Root navigator key — accessible from main.dart for MCP tools.
final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

// ── Router ──────────────────────────────────────────────────────────────────

/// The application [GoRouter] instance.
///
/// Accessible from main.dart for MCP navigation tools.
final GoRouter router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/discover',
  redirect: _authGuard,
  routes: [
    // ── Onboarding (outside shell — no bottom nav) ────────────────────────
    GoRoute(
      path: '/onboarding/phone',
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (context, state) => _buildFullScreenModal(
        state,
        const PhoneAuthScreen(),
      ),
    ),
    GoRoute(
      path: '/onboarding/profile',
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (context, state) => _buildFullScreenModal(
        state,
        const NamePhotoScreen(),
      ),
    ),
    GoRoute(
      path: '/onboarding/vibes',
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (context, state) => _buildFullScreenModal(
        state,
        const VibeSelectionScreen(),
      ),
    ),
    GoRoute(
      path: '/onboarding/permissions',
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (context, state) => _buildFullScreenModal(
        state,
        const PermissionsScreen(),
      ),
    ),

    // ── Debug: Widget Showcase ─────────────────────────────────────────────
    GoRoute(
      path: '/showcase',
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (context, state) => _buildSlideTransition(
        state,
        const WidgetShowcaseScreen(),
      ),
    ),

    // ── Shell: 4-tab bottom navigation ────────────────────────────────────
    StatefulShellRoute.indexedStack(
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state, navigationShell) => AppShell(
        navigationShell: navigationShell,
      ),
      branches: [
        // ── Branch 0: Discover ──────────────────────────────────────────
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/discover',
              pageBuilder: (context, state) => const NoTransitionPage(
                child: DiscoverScreen(),
              ),
              routes: [
                GoRoute(
                  path: 'venue/:venueId',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) => _buildSlideTransition(
                    state,
                    VenueDetailScreen(
                      venueId: state.pathParameters['venueId']!,
                    ),
                  ),
                ),
                GoRoute(
                  path: 'event/:eventId',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) => _buildSlideTransition(
                    state,
                    EventDetailScreen(
                      eventId: state.pathParameters['eventId']!,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),

        // ── Branch 1: Waves ─────────────────────────────────────────────
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/waves',
              pageBuilder: (context, state) => const NoTransitionPage(
                child: WavesListScreen(),
              ),
              routes: [
                GoRoute(
                  path: 'sent/:waveId',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) => _buildSlideTransition(
                    state,
                    WaveSentScreen(
                      waveId: state.pathParameters['waveId']!,
                      recipientName:
                          state.uri.queryParameters['name'],
                      recipientPhotoUrl:
                          state.uri.queryParameters['photoUrl'],
                    ),
                  ),
                ),
                GoRoute(
                  path: 'mutual/:waveId',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) => _buildSlideTransition(
                    state,
                    MutualWaveScreen(
                      waveId: state.pathParameters['waveId']!,
                      collabId:
                          state.uri.queryParameters['collabId'] ?? '',
                      otherUserName:
                          state.uri.queryParameters['name'] ?? 'them',
                      otherUserPhotoUrl:
                          state.uri.queryParameters['photoUrl'],
                      currentUserPhotoUrl:
                          state.uri.queryParameters['currentPhotoUrl'],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),

        // ── Branch 2: Collabs ───────────────────────────────────────────
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/collabs',
              pageBuilder: (context, state) => const NoTransitionPage(
                child: CollabsListScreen(),
              ),
              routes: [
                GoRoute(
                  path: 'plan/:context',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) => _buildSlideTransition(
                    state,
                    PlanSomethingScreen(
                      contextId: state.pathParameters['context']!,
                      partnerName:
                          state.uri.queryParameters['name'],
                      partnerPhotoUrl:
                          state.uri.queryParameters['photoUrl'],
                      venueName:
                          state.uri.queryParameters['venue'],
                      parentCollabId:
                          state.uri.queryParameters['parentCollabId'],
                      waveId:
                          state.uri.queryParameters['waveId'],
                      toUserId:
                          state.uri.queryParameters['toUserId'],
                    ),
                  ),
                ),
                GoRoute(
                  path: 'incoming/:collabId',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) => _buildSlideTransition(
                    state,
                    CollabIncomingScreen(
                      collabId: state.pathParameters['collabId']!,
                    ),
                  ),
                ),
                GoRoute(
                  path: 'confirmed/:collabId',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) => _buildSlideTransition(
                    state,
                    CollabConfirmedScreen(
                      collabId: state.pathParameters['collabId']!,
                    ),
                  ),
                ),
                GoRoute(
                  path: ':collabId/chat',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) => _buildSlideTransition(
                    state,
                    ChatScreen(
                      collabId: state.pathParameters['collabId']!,
                    ),
                  ),
                ),
                GoRoute(
                  path: ':collabId/call',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) {
                    final queryParams = state.uri.queryParameters;
                    return _buildSlideTransition(
                      state,
                      CallScreen(
                        collabId: state.pathParameters['collabId']!,
                        isVideo: queryParams['isVideo'] == 'true',
                        partnerName: queryParams['partnerName'] ?? '',
                        partnerPhotoUrl: queryParams['partnerPhotoUrl'],
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),

        // ── Branch 3: Profile ───────────────────────────────────────────
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              pageBuilder: (context, state) => const NoTransitionPage(
                child: ProfileScreen(),
              ),
              routes: [
                GoRoute(
                  path: 'edit',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) => _buildSlideTransition(
                    state,
                    const EditProfileScreen(),
                  ),
                ),
                GoRoute(
                  path: 'notifications',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) => _buildSlideTransition(
                    state,
                    const NotificationSettingsScreen(),
                  ),
                ),
                GoRoute(
                  path: 'privacy',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) => _buildSlideTransition(
                    state,
                    const PrivacyScreen(),
                  ),
                ),
                GoRoute(
                  path: 'blocked',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (context, state) => _buildSlideTransition(
                    state,
                    const BlockedUsersScreen(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);

// ── Auth Guard ──────────────────────────────────────────────────────────────

/// Route redirect for authentication gating.
///
/// Redirects unauthenticated users to `/onboarding/phone`.
/// Redirects authenticated but un-onboarded users to `/onboarding/profile`.
/// Redirects fully onboarded users away from onboarding to `/discover`.
String? _authGuard(BuildContext context, GoRouterState state) {
  final authState = getIt<AuthCubit>().state;
  final isOnboarding = state.matchedLocation.startsWith('/onboarding');

  return authState.when(
    initial: () => null, // Still loading — don't redirect yet.
    codeSent: (_) => null,
    verifying: () => null,
    authenticated: (user) {
      if (!user.isOnboarded && !isOnboarding) {
        return '/onboarding/profile';
      }
      if (user.isOnboarded && isOnboarding) {
        return '/discover';
      }
      return null;
    },
    unauthenticated: () {
      if (!isOnboarding) return '/onboarding/phone';
      return null;
    },
    error: (_) => null,
  );
}

// ── Transitions ─────────────────────────────────────────────────────────────

/// Horizontal slide with spring physics for detail/push routes.
///
/// Spring: stiffness 280, damping 24 per brand motion spec.
CustomTransitionPage<void> _buildSlideTransition(
  GoRouterState state,
  Widget child,
) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final springAnimation = CurvedAnimation(
        parent: animation,
        curve: _SpringCurve(),
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(springAnimation),
        child: child,
      );
    },
  );
}

/// Vertical slide up for full-screen modals (onboarding).
///
/// 300ms ease-out per brand motion spec.
CustomTransitionPage<void> _buildFullScreenModal(
  GoRouterState state,
  Widget child,
) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOut,
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      );
    },
  );
}

/// Custom spring curve matching brand spec: stiffness 280, damping 24.
class _SpringCurve extends Curve {
  @override
  double transformInternal(double t) {
    // Overdamped spring approximation: 1 - (1 + ωt) * e^(-ωt)
    // stiffness: 280, damping: 24, mass: 1 → ω = stiffness / damping ≈ 11.67
    const omega = 280.0 / 24.0;
    return 1 - (1 + omega * t) * math.exp(-omega * t);
  }
}

// ── All route paths (for MCP list_routes tool) ──────────────────────────────

/// Complete list of all registered route paths.
const allRoutePaths = [
  '/showcase',
  '/discover',
  '/discover/venue/:venueId',
  '/discover/event/:eventId',
  '/waves',
  '/waves/sent/:waveId',
  '/waves/mutual/:waveId',
  '/collabs',
  '/collabs/plan/:context',
  '/collabs/incoming/:collabId',
  '/collabs/confirmed/:collabId',
  '/collabs/:collabId/chat',
  '/collabs/:collabId/call',
  '/profile',
  '/profile/edit',
  '/profile/notifications',
  '/profile/privacy',
  '/profile/blocked',
  '/onboarding/phone',
  '/onboarding/profile',
  '/onboarding/vibes',
  '/onboarding/permissions',
];

// ── App Widget ──────────────────────────────────────────────────────────────

/// Root widget for the Roam application.
class RoamApp extends StatelessWidget {
  const RoamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>.value(value: getIt<AuthCubit>()),
        BlocProvider<OnboardingCubit>(
          create: (_) => getIt<OnboardingCubit>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Roam',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme(),
        darkTheme: AppTheme.darkTheme(),
        themeMode: ThemeMode.dark,
        routerConfig: router,
      ),
    );
  }
}
