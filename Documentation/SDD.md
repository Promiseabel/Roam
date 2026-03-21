# Roam -- System Design Document (SDD)

**Version**: 1.0.0
**Date**: 2026-03-18
**Author**: Backend Architect & Developer
**Status**: Draft
**App Tagline**: "for all the people within reach"

---

## Table of Contents

1. [System Overview](#1-system-overview)
2. [Architecture Design](#2-architecture-design)
3. [Firestore Data Model](#3-firestore-data-model)
4. [Firestore Security Rules](#4-firestore-security-rules)
5. [Cloud Functions](#5-cloud-functions)
6. [Authentication & Authorization](#6-authentication--authorization)
7. [Real-Time Architecture](#7-real-time-architecture)
8. [API Integration Design](#8-api-integration-design)
9. [State Management Design](#9-state-management-design)
10. [Error Handling Architecture](#10-error-handling-architecture)
11. [Caching & Offline Strategy](#11-caching--offline-strategy)
12. [Scalability Considerations](#12-scalability-considerations)
13. [Security Threat Model](#13-security-threat-model)
14. [Infrastructure & Deployment](#14-infrastructure--deployment)

---

## 1. System Overview

### 1.1 Purpose

Roam is a real-world social discovery app for iOS and Android that enables people to connect with others physically nearby at venues, events, and shared spaces. Unlike traditional social apps that connect people digitally, Roam anchors interactions to physical proximity -- you can only interact with people who are checked in at the same or nearby venues.

### 1.2 Core Flow

```
Check In → Set Vibe → Wave → Mutual Wave → Spontaneous Collab (auto) → Chat Opens
                                          → Plan Collab (manual)     → Confirm → Chat Opens
```

A user checks into a venue, sets their current vibe (mood/intent), sees other checked-in users at that venue, sends a Wave (expression of interest), and if the Wave is mutual, a spontaneous collab is auto-created with immediate chat access. Users can also propose a planned Collab (a plan to meet with where, when, and note) -- chat unlocks when the planned collab is confirmed. Spontaneous collabs naturally expire when users leave or after 2 hours.

### 1.3 High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                      CLIENT LAYER                           │
│                                                             │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐   │
│  │ Discover  │  │  Waves   │  │ Collabs  │  │ Profile  │   │
│  │  (Map)   │  │  (List)  │  │  (List)  │  │ (Detail) │   │
│  └────┬─────┘  └────┬─────┘  └────┬─────┘  └────┬─────┘   │
│       │              │              │              │         │
│  ┌────┴──────────────┴──────────────┴──────────────┴─────┐  │
│  │              BLoC / HydratedCubit Layer               │  │
│  │         (Events → States, Optimistic UI)              │  │
│  └────┬──────────────┬──────────────┬──────────────┬─────┘  │
│       │              │              │              │         │
│  ┌────┴──────────────┴──────────────┴──────────────┴─────┐  │
│  │              Repository Layer                         │  │
│  │    (Abstractions over data sources, caching)          │  │
│  └────┬──────────────┬──────────────┬──────────────┬─────┘  │
│       │              │              │              │         │
│  ┌────┴────┐   ┌─────┴─────┐  ┌────┴────┐  ┌─────┴──────┐ │
│  │Firestore│   │Google Maps│  │Firebase │  │  Firebase  │ │
│  │  SDK    │   │& Places   │  │  Auth   │  │  Storage   │ │
│  └────┬────┘   └─────┬─────┘  └────┬────┘  └─────┬──────┘ │
└───────┼──────────────┼──────────────┼──────────────┼────────┘
        │              │              │              │
========│==============│==============│==============│==========
        │              │              │              │
┌───────┼──────────────┼──────────────┼──────────────┼────────┐
│       ▼              ▼              ▼              ▼        │
│                    FIREBASE BACKEND                         │
│                                                             │
│  ┌────────────┐  ┌──────────────┐  ┌───────────────────┐   │
│  │  Firestore  │  │ Cloud        │  │ Cloud Storage     │   │
│  │  Database   │  │ Functions    │  │ (photos, media)   │   │
│  │  (NoSQL)    │  │ (v2, Node)   │  │                   │   │
│  └─────────────┘  └──────────────┘  └───────────────────┘   │
│                                                             │
│  ┌────────────┐  ┌──────────────┐  ┌───────────────────┐   │
│  │ Firebase    │  │ FCM (Push    │  │ Remote Config     │   │
│  │ Auth        │  │ Notifications│  │ (Feature Flags)   │   │
│  └─────────────┘  └──────────────┘  └───────────────────┘   │
│                                                             │
│  ┌──────────────────────────────────────────────────────┐   │
│  │         Google Maps Platform (Places API)            │   │
│  └──────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

### 1.4 Design Principles

| Principle | Application in Roam |
|---|---|
| **SLON** | Each feature module does one clear thing. No multi-purpose collections. |
| **KISS** | Firestore-native patterns over custom backends. BLoC over complex reactive chains. |
| **DRY** | Shared models in `core/`, shared widgets in `shared/`, Cloud Function helpers extracted. |
| **Occam's Razor** | Every collection, index, and Cloud Function must justify its existence with a concrete query or feature. |
| **Root Cause Focus** | Privacy by architecture (venue-level only), not by policy bolted on after. |

### 1.5 Performance Targets

| Metric | Target | Measurement |
|---|---|---|
| Map pin load | < 1.5s | Time from Discover tab open to pins rendered |
| Wave delivery | < 500ms | Time from send tap to recipient notification |
| Check-in propagation | < 3s | Time from check-in to appearing on venue for other users |
| Chat message delivery | < 1s | Time from send to visible in recipient UI |
| App cold start | < 3s | Time from tap to interactive Discover screen |
| Firestore cache hit | < 100ms | HydratedCubit restores cached state on reopen |

---

## 2. Architecture Design

### 2.1 Feature-First BLoC Architecture

```
lib/
├── core/
│   ├── constants/          # App-wide constants, durations, limits
│   ├── enums/              # CheckInStatus, WaveStatus, CollabStatus, VibeType
│   ├── errors/             # AppException hierarchy, Failure sealed class
│   ├── utils/              # Formatters, validators, geo utilities
│   ├── services/           # AuthService, LocationService, NotificationService
│   └── di/                 # injectable configuration, get_it setup
│
├── shared/
│   ├── theme/              # FlexColorScheme config, semantic color tokens
│   ├── widgets/            # RoamAvatar, RoamCard, VibeChip, EmptyState
│   └── extensions/         # BuildContext extensions, DateTime extensions
│
├── features/
│   ├── auth/               # Phone verification, onboarding
│   ├── discover/           # Map view, venue pins, nearby venues
│   ├── venue/              # Venue detail, checked-in users list
│   ├── check_in/           # Check-in flow, vibe selection
│   ├── events/             # Event creation, event detail, attendees
│   ├── waves/              # Wave list, send/receive waves
│   ├── collabs/            # Collab proposals, confirmed collabs list
│   ├── chat/               # Chat screen, messages
│   ├── profile/            # User profile, edit profile
│   ├── notifications/      # Notification list, badge management
│   └── privacy/            # Privacy filter settings, vibe filter
│
├── app.dart                # MaterialApp.router, GoRouter, MultiBlocProvider
└── main.dart               # Firebase init, DI init, HydratedBloc storage init
```

### 2.2 Layer Diagram (Per Feature)

```
┌─────────────────────────────────────────┐
│           PRESENTATION LAYER            │
│  StatelessWidget + BlocBuilder          │
│  Skeletonizer (loading)                 │
│  flutter_animate (loaded transitions)   │
│  CachedNetworkImage (all photos)        │
└──────────────────┬──────────────────────┘
                   │ reads state, dispatches events
                   ▼
┌─────────────────────────────────────────┐
│              LOGIC LAYER                │
│  BLoC (complex event flows)            │
│  HydratedCubit (persistent state)      │
│  Freezed sealed states + events         │
│  Optimistic UI for toggles/sends        │
└──────────────────┬──────────────────────┘
                   │ calls repository methods
                   ▼
┌─────────────────────────────────────────┐
│               DATA LAYER               │
│  Repository interface (abstract)        │
│  Repository implementation (Firestore)  │
│  Freezed models + fromFirestore/toMap   │
│  Data sources (remote, cache)           │
└──────────────────┬──────────────────────┘
                   │ Firestore SDK / Google APIs
                   ▼
┌─────────────────────────────────────────┐
│          EXTERNAL SERVICES              │
│  Cloud Firestore (data)                 │
│  Firebase Auth (identity)               │
│  Cloud Storage (media)                  │
│  Google Maps & Places (geo)             │
│  FCM (push notifications)              │
└─────────────────────────────────────────┘
```

### 2.3 Feature Module Structure

Each feature follows the same internal structure:

```
features/waves/
├── data/
│   ├── models/
│   │   └── wave_model.dart           # @freezed, fromFirestore, toMap
│   └── repositories/
│       ├── wave_repository.dart       # abstract interface
│       └── wave_repository_impl.dart  # Firestore implementation
├── logic/
│   ├── waves_bloc.dart               # BLoC + events + states (part files)
│   ├── waves_event.dart              # part of waves_bloc.dart
│   └── waves_state.dart              # part of waves_bloc.dart
└── presentation/
    ├── screens/
    │   └── waves_screen.dart
    └── widgets/
        ├── wave_card.dart
        └── wave_list_skeleton.dart
```

### 2.4 Cross-Feature Dependency Rules

```
Feature A ──X──▶ Feature B        (NEVER import directly between features)

Feature A ──────▶ core/            (allowed: shared types, services, errors)
Feature A ──────▶ shared/          (allowed: shared widgets, theme)

core/     ──X──▶ features/         (NEVER: core must not depend on features)
shared/   ──X──▶ features/         (NEVER: shared must not depend on features)
```

**Cross-feature coordination**: When Feature A needs to react to Feature B's state changes (e.g., Waves needs to know about Check-In), use one of:
1. **Shared repository**: Both features depend on the same repository in `core/`
2. **BLoC-to-BLoC StreamSubscription**: Feature A's BLoC subscribes to Feature B's BLoC stream (never direct reference)
3. **Event bus via DI**: A lightweight event stream registered in get_it

### 2.5 Dependency Injection Design

```dart
// core/di/injection.dart
@InjectableInit(preferRelativeImports: true)
Future<void> configureDependencies() async => getIt.init();

// Registration pattern:
// @injectable              → factory (new instance each time)
// @lazySingleton           → singleton (created on first use)
// @preResolve              → async singleton (resolved at startup)

// Repository registration:
@LazySingleton(as: WaveRepository)
class WaveRepositoryImpl implements WaveRepository { ... }

// BLoC registration:
@injectable
class WavesBloc extends Bloc<WavesEvent, WavesState> {
  WavesBloc(this._waveRepository, this._authService) : super(...);
}

// Providing to widget tree:
BlocProvider(
  create: (_) => getIt<WavesBloc>()..add(const WavesEvent.started()),
  child: const WavesScreen(),
)
```

### 2.6 Navigation Design (GoRouter)

```dart
// Four-tab shell with nested navigation
GoRouter(
  initialLocation: '/discover',
  routes: [
    StatefulShellRoute.indexedStack(
      branches: [
        // Tab 1: Discover (Map)
        StatefulShellBranch(routes: [
          GoRoute(path: '/discover', builder: (_, __) => const DiscoverScreen(),
            routes: [
              GoRoute(path: 'venue/:venueId', builder: ...),    // Venue detail
              GoRoute(path: 'event/:eventId', builder: ...),    // Event detail
            ],
          ),
        ]),
        // Tab 2: Waves
        StatefulShellBranch(routes: [
          GoRoute(path: '/waves', builder: (_, __) => const WavesScreen()),
        ]),
        // Tab 3: Collabs
        StatefulShellBranch(routes: [
          GoRoute(path: '/collabs', builder: (_, __) => const CollabsScreen(),
            routes: [
              GoRoute(path: ':collabId/chat', builder: ...),    // Chat screen
            ],
          ),
        ]),
        // Tab 4: Profile
        StatefulShellBranch(routes: [
          GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen(),
            routes: [
              GoRoute(path: 'edit', builder: ...),              // Edit profile
              GoRoute(path: 'privacy', builder: ...),           // Privacy settings
              GoRoute(path: 'notifications', builder: ...),     // Notifications
            ],
          ),
        ]),
      ],
    ),
    // Auth flow (outside shell)
    GoRoute(path: '/auth', builder: (_, __) => const AuthScreen()),
    GoRoute(path: '/onboarding', builder: (_, __) => const OnboardingScreen()),
  ],
  redirect: (context, state) {
    final isLoggedIn = getIt<AuthService>().isAuthenticated;
    final isAuthRoute = state.matchedLocation.startsWith('/auth');
    if (!isLoggedIn && !isAuthRoute) return '/auth';
    if (isLoggedIn && isAuthRoute) return '/discover';
    return null;
  },
)
```

---

## 3. Firestore Data Model

### 3.1 Collection Overview

All collections are top-level (root). Rationale: every collection is queried independently across users and venues. Subcollections would require collection group queries with higher cost and complexity.

```
Firestore Root
├── users          # User profiles, preferences
│   └── blockedUsers  # Subcollection: blocked user IDs
├── venues         # Cached venue data from Google Places
├── checkIns       # Active and historical check-ins
├── waves          # Wave interactions between users
├── collabs        # Collab proposals and confirmed meetups
├── messages       # Chat messages (one collection, partitioned by collabId)
├── events         # User-created events at venues
├── notifications  # Push notification records
└── reports        # User-submitted reports for moderation
```

### 3.2 Collection: `users`

**Purpose**: User identity, profile data, and privacy preferences.

| Field | Type | Required | Default | Constraints |
|---|---|---|---|---|
| `uid` | `string` | Yes | (Auth UID) | Document ID = Firebase Auth UID |
| `firstName` | `string` | Yes | -- | 1-20 characters, no special characters |
| `photoUrl` | `string?` | No | `null` | Cloud Storage URL, max 2048 chars |
| `bannerUrl` | `string?` | No | `null` | Cloud Storage URL, max 2048 chars |
| `bio` | `string?` | No | `null` | Max 150 characters |
| `vibes` | `string[]` | Yes | `[]` | Max 4 vibes, from predefined enum |
| `privacyFilter` | `string[]` | Yes | `[]` | Vibe types this user wants to see. Empty = show all |
| `phoneNumber` | `string` | Yes | -- | E.164 format, verified via Firebase Auth |
| `fcmToken` | `string?` | No | `null` | Firebase Cloud Messaging token |
| `isOnboarded` | `boolean` | Yes | `false` | Completed onboarding flow |
| `activeCheckInId` | `string?` | No | `null` | Denormalized: current check-in document ID |
| `createdAt` | `timestamp` | Yes | Server | `FieldValue.serverTimestamp()` |
| `updatedAt` | `timestamp` | Yes | Server | Updated on every profile change |
| `deletedAt` | `timestamp?` | No | `null` | Soft delete marker |

**Document size estimate**: ~500 bytes per user document.

**Indexes**: Single-field auto-indexes are sufficient. No composite indexes needed for user queries.

### 3.3 Collection: `venues`

**Purpose**: Cached Google Places venue data. Populated on first search/check-in, refreshed periodically by Cloud Function.

| Field | Type | Required | Default | Constraints |
|---|---|---|---|---|
| `placeId` | `string` | Yes | -- | Document ID = Google Place ID |
| `name` | `string` | Yes | -- | Venue name from Google Places |
| `address` | `string` | Yes | -- | Formatted address |
| `location` | `geopoint` | Yes | -- | Firestore GeoPoint (lat/lng) |
| `viewport` | `map` | No | `null` | `{ne: geopoint, sw: geopoint}` for map bounds |
| `types` | `string[]` | Yes | `[]` | Google Places types (restaurant, bar, park, etc.) |
| `photoReference` | `string?` | No | `null` | Google Places photo reference |
| `activeCheckInCount` | `number` | Yes | `0` | Denormalized count of active check-ins |
| `lastRefreshedAt` | `timestamp` | Yes | Server | When venue data was last fetched from Google |
| `createdAt` | `timestamp` | Yes | Server | First time venue was cached |
| `updatedAt` | `timestamp` | Yes | Server | Last metadata update |

**Document size estimate**: ~800 bytes per venue document.

**Denormalization rationale**: `activeCheckInCount` is denormalized to avoid counting check-ins on every map render. Updated via Cloud Function or transaction on check-in/check-out.

**Composite Indexes**:

| Index | Fields | Scope | Query |
|---|---|---|---|
| `venues_by_type_and_count` | `types` ASC, `activeCheckInCount` DESC | COLLECTION | Filter venues by type, sorted by activity |

### 3.4 Collection: `checkIns`

**Purpose**: Records of user check-ins at venues. One active check-in per user enforced by application logic and Cloud Functions.

| Field | Type | Required | Default | Constraints |
|---|---|---|---|---|
| `id` | `string` | Yes | Auto | Auto-generated document ID |
| `userId` | `string` | Yes | -- | Reference to `users/{uid}` |
| `venueId` | `string` | Yes | -- | Reference to `venues/{placeId}` |
| `eventId` | `string?` | No | `null` | Reference to `events/{eventId}` if checking into an event |
| `vibe` | `string` | Yes | -- | From predefined VibeType enum |
| `status` | `string` | Yes | `'active'` | `active`, `expired`, `checkedOut` |
| `venueName` | `string` | Yes | -- | Denormalized from venue for list display |
| `userName` | `string` | Yes | -- | Denormalized from user for venue detail display |
| `userPhotoUrl` | `string?` | No | `null` | Denormalized from user |
| `checkedInAt` | `timestamp` | Yes | Server | When the check-in was created |
| `expiresAt` | `timestamp` | Yes | -- | Safety-net fallback: `checkedInAt + 24 hours`. Primary checkout is proximity-based (PRD 4.2.1). |
| `checkedOutAt` | `timestamp?` | No | `null` | When user manually checked out |
| `deletedAt` | `timestamp?` | No | `null` | Soft delete marker |

**Document size estimate**: ~400 bytes per check-in document.

**Business rules**:
- New check-in soft-deletes (sets `status = 'checkedOut'`) the user's previous active check-in via transaction
- `expiresAt` is set to 4 hours from creation; Cloud Function marks expired check-ins
- `activeCheckInId` on the user document is updated atomically with check-in creation

**Composite Indexes**:

| Index | Fields | Scope | Query |
|---|---|---|---|
| `checkins_active_by_venue` | `venueId` ASC, `status` ASC, `checkedInAt` DESC | COLLECTION | List active check-ins at a venue |
| `checkins_active_by_user` | `userId` ASC, `status` ASC, `checkedInAt` DESC | COLLECTION | Find user's active check-in |
| `checkins_by_event` | `eventId` ASC, `status` ASC, `checkedInAt` DESC | COLLECTION | List check-ins at an event |
| `checkins_expired` | `status` ASC, `expiresAt` ASC | COLLECTION | Cloud Function: find expired check-ins to clean up |

### 3.5 Collection: `waves`

**Purpose**: Expression of interest between two users at a venue. Waves are venue-scoped and time-limited.

| Field | Type | Required | Default | Constraints |
|---|---|---|---|---|
| `id` | `string` | Yes | Auto | Auto-generated document ID |
| `fromUserId` | `string` | Yes | -- | User who sent the wave |
| `toUserId` | `string` | Yes | -- | User who receives the wave |
| `venueId` | `string` | Yes | -- | Venue where both users are checked in |
| `status` | `string` | Yes | `'sent'` | `sent`, `mutual`, `expired`, `dismissed` |
| `fromUserName` | `string` | Yes | -- | Denormalized for notification display |
| `fromUserPhotoUrl` | `string?` | No | `null` | Denormalized for notification display |
| `toUserName` | `string` | Yes | -- | Denormalized for list display |
| `toUserPhotoUrl` | `string?` | No | `null` | Denormalized for list display |
| `venueName` | `string` | Yes | -- | Denormalized for display |
| `createdAt` | `timestamp` | Yes | Server | When the wave was sent |
| `expiresAt` | `timestamp` | Yes | -- | `createdAt + 2 hours` |
| `mutualAt` | `timestamp?` | No | `null` | When the wave became mutual |
| `deletedAt` | `timestamp?` | No | `null` | Soft delete marker |

**Document size estimate**: ~500 bytes per wave document.

**Mutual wave logic**: When User B waves at User A, the system checks for an existing wave from A to B at the same venue. If found, both waves are updated to `status = 'mutual'`. This is handled in a Cloud Function or transaction to prevent race conditions.

On mutual wave detection, the `onWaveMutualDetection` Cloud Function also auto-creates a spontaneous collab (see Section 3.6) and sends a `system_welcome` message to the collab's chat.

**Composite Indexes**:

| Index | Fields | Scope | Query |
|---|---|---|---|
| `waves_received` | `toUserId` ASC, `status` ASC, `createdAt` DESC | COLLECTION | List waves received by a user, filtered by status |
| `waves_sent` | `fromUserId` ASC, `status` ASC, `createdAt` DESC | COLLECTION | List waves sent by a user, filtered by status |
| `waves_mutual_check` | `fromUserId` ASC, `toUserId` ASC, `venueId` ASC, `status` ASC | COLLECTION | Check for existing wave (mutual detection) |
| `waves_by_venue` | `venueId` ASC, `status` ASC, `createdAt` DESC | COLLECTION | List all waves at a venue |
| `waves_expired` | `status` ASC, `expiresAt` ASC | COLLECTION | Cloud Function: find expired waves to clean up |

### 3.6 Collection: `collabs`

**Purpose**: A connection between two users. Spontaneous collabs are auto-created on mutual wave with immediate chat access. Planned collabs are user-proposed meetups with Where, When, and Note that require confirmation before chat unlocks.

| Field | Type | Required | Default | Constraints |
|---|---|---|---|---|
| `id` | `string` | Yes | Auto | Auto-generated document ID |
| `userIds` | `string[]` | Yes | -- | Exactly 2 user IDs, sorted alphabetically |
| `proposerId` | `string` | Yes | -- | User who proposed the collab |
| `waveId` | `string` | Yes | -- | Reference to the mutual wave that led to this collab |
| `where` | `string` | Yes | -- | Proposed meeting location (free text) |
| `when` | `string` | Yes | -- | Proposed meeting time (free text) |
| `note` | `string?` | No | `null` | Optional message from proposer, max 280 chars |
| `format` | `string` | Yes | -- | `coffee`, `walk`, `lunch`, `drinks`, `activity`, `other` |
| `status` | `string` | Yes | `'pending'` | `pending`, `confirmed`, `active`, `inactive`, `completed`, `declined`, `cancelled` |
| `origin` | `string` | Yes | -- | `spontaneous` or `planned` |
| `inactiveAt` | `timestamp?` | No | `null` | When collab became inactive (spontaneous only) |
| `expiresAt` | `timestamp?` | No | `null` | Auto-expiry time for spontaneous collabs (`createdAt + 2 hours`) |
| `parentCollabId` | `string?` | No | `null` | For planned collabs created from a spontaneous collab |
| `proposerName` | `string` | Yes | -- | Denormalized |
| `proposerPhotoUrl` | `string?` | No | `null` | Denormalized |
| `recipientName` | `string` | Yes | -- | Denormalized |
| `recipientPhotoUrl` | `string?` | No | `null` | Denormalized |
| `chatId` | `string` | Yes | -- | Same as collab document ID (collab IS the chat container) |
| `lastMessageText` | `string?` | No | `null` | Denormalized for Collabs list preview |
| `lastMessageAt` | `timestamp?` | No | `null` | Denormalized for sorting |
| `confirmedAt` | `timestamp?` | No | `null` | When recipient confirmed |
| `createdAt` | `timestamp` | Yes | Server | When collab was proposed |
| `updatedAt` | `timestamp` | Yes | Server | Last status change |
| `deletedAt` | `timestamp?` | No | `null` | Soft delete marker |

**Document size estimate**: ~700 bytes per collab document.

**Business rules**:
- Only users with a mutual wave can propose a Collab
- Chat (messages collection filtered by `collabId`) is accessible when `status` is `active` (read-write) or `inactive`/`completed` (read-only). Chat is locked when status is `pending`, `declined`, or `cancelled`.
- `chatId` equals the collab document ID for simplicity
- Spontaneous collabs are auto-created by `onWaveMutualDetection` with `origin = 'spontaneous'`, `status = 'active'`, `expiresAt = createdAt + 2 hours`
- Spontaneous collabs transition to `inactive` when either user checks out, the 2-hour cap is reached, or either user explicitly ends the connection
- Planned collabs can reference a spontaneous collab via `parentCollabId`

**Composite Indexes**:

| Index | Fields | Scope | Query |
|---|---|---|---|
| `collabs_by_user` | `userIds` ARRAY_CONTAINS, `status` ASC, `updatedAt` DESC | COLLECTION | List collabs for a user, filtered by status |
| `collabs_by_user_recent` | `userIds` ARRAY_CONTAINS, `deletedAt` ASC, `lastMessageAt` DESC | COLLECTION | Collabs list sorted by recent activity |

### 3.7 Collection: `messages`

**Purpose**: Chat messages within a Collab. Top-level collection filtered by `collabId`.

| Field | Type | Required | Default | Constraints |
|---|---|---|---|---|
| `id` | `string` | Yes | Auto | Auto-generated document ID |
| `collabId` | `string` | Yes | -- | Reference to `collabs/{collabId}` |
| `senderId` | `string` | Yes | -- | Reference to `users/{uid}` |
| `text` | `string` | Yes | -- | Message content, max 2000 chars |
| `type` | `string` | Yes | `'text'` | `text`, `image`, `system`, `system_welcome`, `system_wind_down`, `system_inactive`, `system_plan_nudge` |
| `imageUrl` | `string?` | No | `null` | Cloud Storage URL for image messages |
| `senderName` | `string` | Yes | -- | Denormalized for display without user lookup |
| `senderPhotoUrl` | `string?` | No | `null` | Denormalized |
| `sentAt` | `timestamp` | Yes | Server | When message was sent |
| `readAt` | `timestamp?` | No | `null` | When recipient read the message |
| `deletedAt` | `timestamp?` | No | `null` | Soft delete marker |

**Document size estimate**: ~400 bytes per message (text), ~500 bytes (image).

**System message subtypes**: `system_welcome`, `system_wind_down`, `system_inactive`, and `system_plan_nudge` are auto-generated by Cloud Functions. `system_welcome` is created by `onWaveMutualDetection` when a spontaneous collab is created. `system_wind_down` and `system_inactive` are created by `onSpontaneousCollabLifecycle`. `system_plan_nudge` is created 30 minutes after spontaneous collab creation.

**Why top-level, not subcollection of collabs**: Messages are the highest-volume collection. Top-level allows independent scaling, easier backup/export, and simpler security rules. The `collabId` field provides the partitioning.

**Composite Indexes**:

| Index | Fields | Scope | Query |
|---|---|---|---|
| `messages_by_collab` | `collabId` ASC, `deletedAt` ASC, `sentAt` DESC | COLLECTION | Load messages for a collab chat, excluding deleted |
| `messages_unread` | `collabId` ASC, `senderId` ASC, `readAt` ASC, `sentAt` DESC | COLLECTION | Count unread messages |

### 3.8 Collection: `events`

**Purpose**: User-created social events at venues. Events are discoverable on the map and have an expiry.

| Field | Type | Required | Default | Constraints |
|---|---|---|---|---|
| `id` | `string` | Yes | Auto | Auto-generated document ID |
| `creatorId` | `string` | Yes | -- | Reference to `users/{uid}` |
| `venueId` | `string?` | No | `null` | Reference to `venues/{placeId}`, null if location is free-text |
| `name` | `string` | Yes | -- | Event name, max 32 chars |
| `description` | `string?` | No | `null` | Max 280 chars |
| `vibe` | `string` | Yes | -- | Primary vibe/mood of the event |
| `radius` | `number` | Yes | `500` | Discovery radius in meters |
| `visibility` | `string` | Yes | `'public'` | `public`, `vibeOnly` (only matching vibes see it) |
| `status` | `string` | Yes | `'active'` | `active`, `expired`, `cancelled` |
| `attendeeCount` | `number` | Yes | `0` | Denormalized count |
| `attendeeIds` | `string[]` | Yes | `[]` | Max 50 attendees stored in array; beyond that, use check-ins |
| `creatorName` | `string` | Yes | -- | Denormalized |
| `creatorPhotoUrl` | `string?` | No | `null` | Denormalized |
| `venueName` | `string?` | No | `null` | Denormalized from venue |
| `venueLocation` | `geopoint?` | No | `null` | Denormalized for map pin |
| `startsAt` | `timestamp` | Yes | -- | Event start time |
| `expiresAt` | `timestamp` | Yes | -- | Event auto-expiry time |
| `createdAt` | `timestamp` | Yes | Server | Document creation |
| `deletedAt` | `timestamp?` | No | `null` | Soft delete marker |

**Document size estimate**: ~900 bytes (with 10 attendees), up to ~2KB (with 50 attendees).

**Composite Indexes**:

| Index | Fields | Scope | Query |
|---|---|---|---|
| `events_active` | `status` ASC, `expiresAt` ASC | COLLECTION | Cloud Function: find expired events |
| `events_by_venue` | `venueId` ASC, `status` ASC, `startsAt` ASC | COLLECTION | List active events at a venue |
| `events_by_creator` | `creatorId` ASC, `status` ASC, `createdAt` DESC | COLLECTION | User's created events |

### 3.9 Collection: `notifications`

**Purpose**: Notification records for the in-app notification feed. Push delivery is via FCM; this collection is for persistence and read tracking.

| Field | Type | Required | Default | Constraints |
|---|---|---|---|---|
| `id` | `string` | Yes | Auto | Auto-generated document ID |
| `userId` | `string` | Yes | -- | Recipient user ID |
| `type` | `string` | Yes | -- | `wave_received`, `wave_mutual`, `collab_proposed`, `collab_confirmed`, `collab_reminder`, `message_received`, `event_nearby`, `event_starting_soon` |
| `title` | `string` | Yes | -- | Notification title text |
| `body` | `string` | Yes | -- | Notification body text |
| `payload` | `map` | Yes | `{}` | Type-specific data: `{waveId, fromUserId}` or `{collabId}` etc. |
| `imageUrl` | `string?` | No | `null` | Sender's photo for rich notifications |
| `readAt` | `timestamp?` | No | `null` | When user tapped/read the notification |
| `createdAt` | `timestamp` | Yes | Server | When notification was created |

**Document size estimate**: ~400 bytes per notification.

**Composite Indexes**:

| Index | Fields | Scope | Query |
|---|---|---|---|
| `notifications_by_user` | `userId` ASC, `readAt` ASC, `createdAt` DESC | COLLECTION | Unread notifications first, then by recency |
| `notifications_by_user_recent` | `userId` ASC, `createdAt` DESC | COLLECTION | All notifications for a user, most recent first |

### 3.10 Collection: `reports`

**Purpose**: User-submitted reports for problematic behavior. Reports are created by the client and reviewed manually by the team.

| Field | Type | Required | Default | Constraints |
|---|---|---|---|---|
| `id` | `string` | Yes | Auto | Auto-generated document ID |
| `reporterId` | `string` | Yes | -- | User who submitted the report |
| `reportedUserId` | `string` | Yes | -- | User being reported |
| `category` | `string` | Yes | -- | `inappropriate_behavior`, `harassment`, `spam_fake`, `other` |
| `description` | `string?` | No | `null` | Optional free text, max 500 chars |
| `status` | `string` | Yes | `'pending'` | `pending`, `reviewed`, `actioned`, `dismissed` |
| `createdAt` | `timestamp` | Yes | Server | When report was submitted |
| `reviewedAt` | `timestamp?` | No | `null` | When report was reviewed by admin |

**Document size estimate**: ~300 bytes per report.

**Business rules**:
- Submitting a report automatically blocks the reported user (creates a `blockedUsers` entry)
- Reports are visible only to admins via Firebase Admin SDK
- No automated actions in V1; manual review by team

**Composite Indexes**:

| Index | Fields | Scope | Query |
|---|---|---|---|
| `reports_pending` | `status` ASC, `createdAt` DESC | COLLECTION | Admin: review pending reports |
| `reports_by_reporter` | `reporterId` ASC, `createdAt` DESC | COLLECTION | Check if user already reported someone |

### 3.11 Subcollection: `users/{uid}/blockedUsers`

**Purpose**: Tracks which users have been blocked by this user. Subcollection under the blocking user's document.

| Field | Type | Required | Default | Constraints |
|---|---|---|---|---|
| `blockedUserId` | `string` | Yes | -- | Document ID = blocked user's UID |
| `blockedAt` | `timestamp` | Yes | Server | When the block was created |

**Document size estimate**: ~100 bytes per blocked user.

**Business rules**:
- Blocking is unidirectional: A blocks B, but B does not know
- Blocked users cannot send waves to the blocker
- Existing waves between blocker and blocked are expired
- Blocked users do not appear in the blocker's people list at venues
- Blocking is checked in security rules for wave creation

### 3.12 Denormalization Strategy

| Denormalized Field | Source | Updated When | Update Mechanism |
|---|---|---|---|
| `venues.activeCheckInCount` | Count of `checkIns` with `status = 'active'` at venue | Check-in/out | Transaction (increment/decrement) |
| `checkIns.venueName` | `venues.name` | Venue name change (rare) | Cloud Function on venue update |
| `checkIns.userName`, `userPhotoUrl` | `users.firstName`, `users.photoUrl` | Profile update | Cloud Function on user update |
| `waves.fromUserName`, etc. | `users.firstName` | Profile update | Cloud Function on user update |
| `collabs.lastMessageText`, `lastMessageAt` | Latest `messages` doc | New message sent | Cloud Function on message create |
| `collabs.proposerName`, etc. | `users.firstName` | Profile update | Cloud Function on user update |
| `events.attendeeCount` | Length of `attendeeIds` | Join/leave event | Transaction |
| `events.venueName`, `venueLocation` | `venues.name`, `venues.location` | Venue data refresh | Cloud Function on venue update |

### 3.11 Data Lifecycle

| Collection | Creation | Active Updates | Soft Delete | Hard Delete | Expiry |
|---|---|---|---|---|---|
| `users` | Auth sign-up | Profile edits | `deletedAt` set on account deletion | 30 days after soft delete (Cloud Function) | Never |
| `venues` | First search/check-in | Periodic refresh | Never | Never | Stale data refreshed after 7 days |
| `checkIns` | User checks in | Vibe change | `status = 'checkedOut'` | 90 days after expiry | 4 hours TTL |
| `waves` | User sends wave | Status change (mutual) | `status = 'expired'` | 30 days after expiry | 2 hours TTL |
| `collabs` | User proposes collab | Status transitions | `deletedAt` set | 90 days after soft delete | Never (user-managed) |
| `messages` | User sends message | Read receipts | `deletedAt` set | 90 days after collab soft delete | Never |
| `events` | User creates event | Attendee changes | `status = 'cancelled'` | 30 days after expiry | At `expiresAt` |
| `notifications` | System creates | Read marking | Never | 90 days after creation | Never (auto-purged) |

---

## 4. Firestore Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    // ═══════════════════════════════════════════
    // HELPER FUNCTIONS
    // ═══════════════════════════════════════════

    function isAuthenticated() {
      return request.auth != null;
    }

    function isOwner(uid) {
      return isAuthenticated() && request.auth.uid == uid;
    }

    function isNotDeleted() {
      return resource.data.deletedAt == null;
    }

    function isValidString(field, minLen, maxLen) {
      return request.resource.data[field] is string
        && request.resource.data[field].size() >= minLen
        && request.resource.data[field].size() <= maxLen;
    }

    function isValidTimestamp(field) {
      return request.resource.data[field] is timestamp;
    }

    function hasField(field) {
      return field in request.resource.data;
    }

    function isParticipant(collabData) {
      return isAuthenticated() && request.auth.uid in collabData.userIds;
    }

    function getCollab(collabId) {
      return get(/databases/$(database)/documents/collabs/$(collabId)).data;
    }

    // ═══════════════════════════════════════════
    // USERS
    // ═══════════════════════════════════════════

    match /users/{uid} {
      // Any authenticated user can read profiles (for venue detail, wave targets)
      allow read: if isAuthenticated();

      // Only the owner can create their own document
      allow create: if isOwner(uid)
        && isValidString('firstName', 1, 20)
        && hasField('createdAt')
        && hasField('updatedAt')
        && request.resource.data.deletedAt == null;

      // Only the owner can update their profile
      allow update: if isOwner(uid)
        && isValidString('firstName', 1, 20)
        // Cannot change uid or createdAt
        && request.resource.data.uid == resource.data.uid
        && request.resource.data.createdAt == resource.data.createdAt
        // Vibes array max 5 items
        && request.resource.data.vibes.size() <= 4;

      // Soft delete only (set deletedAt), never hard delete from client
      allow delete: if false;
    }

    // ═══════════════════════════════════════════
    // VENUES
    // ═══════════════════════════════════════════

    match /venues/{placeId} {
      // Any authenticated user can read venue data
      allow read: if isAuthenticated();

      // Venues are created by the app when first encountered
      allow create: if isAuthenticated()
        && isValidString('name', 1, 200)
        && hasField('location')
        && hasField('createdAt');

      // Only Cloud Functions update venues (refresh data, update counts)
      // Client can update activeCheckInCount via transaction
      allow update: if isAuthenticated()
        // Only allow updating activeCheckInCount from client
        && request.resource.data.name == resource.data.name
        && request.resource.data.placeId == resource.data.placeId
        && request.resource.data.location == resource.data.location;

      allow delete: if false;
    }

    // ═══════════════════════════════════════════
    // CHECK-INS
    // ═══════════════════════════════════════════

    match /checkIns/{checkInId} {
      // Any authenticated user can read check-ins
      // (needed to see who is at a venue)
      allow read: if isAuthenticated();

      // Only the checking-in user can create
      allow create: if isAuthenticated()
        && request.resource.data.userId == request.auth.uid
        && isValidString('vibe', 1, 50)
        && hasField('venueId')
        && hasField('checkedInAt')
        && hasField('expiresAt')
        && request.resource.data.status == 'active';

      // Owner can update their own check-in (change vibe, check out)
      allow update: if isAuthenticated()
        && resource.data.userId == request.auth.uid
        // Cannot change userId or venueId after creation
        && request.resource.data.userId == resource.data.userId
        && request.resource.data.venueId == resource.data.venueId;

      allow delete: if false;
    }

    // ═══════════════════════════════════════════
    // WAVES
    // ═══════════════════════════════════════════

    match /waves/{waveId} {
      // Participants can read waves they sent or received
      allow read: if isAuthenticated()
        && (resource.data.fromUserId == request.auth.uid
            || resource.data.toUserId == request.auth.uid);

      // Sender creates the wave
      allow create: if isAuthenticated()
        && request.resource.data.fromUserId == request.auth.uid
        && request.resource.data.fromUserId != request.resource.data.toUserId
        && hasField('venueId')
        && hasField('toUserId')
        && request.resource.data.status == 'sent'
        && hasField('expiresAt');

      // Participants can update status (mutual, dismissed)
      allow update: if isAuthenticated()
        && (resource.data.fromUserId == request.auth.uid
            || resource.data.toUserId == request.auth.uid)
        // Cannot change the core identity fields
        && request.resource.data.fromUserId == resource.data.fromUserId
        && request.resource.data.toUserId == resource.data.toUserId
        && request.resource.data.venueId == resource.data.venueId;

      allow delete: if false;
    }

    // ═══════════════════════════════════════════
    // COLLABS
    // ═══════════════════════════════════════════

    match /collabs/{collabId} {
      // Only participants can read their collabs
      allow read: if isParticipant(resource.data);

      // Proposer creates the collab; must be a participant
      allow create: if isAuthenticated()
        && request.auth.uid in request.resource.data.userIds
        && request.resource.data.proposerId == request.auth.uid
        && request.resource.data.userIds.size() == 2
        && request.resource.data.status == 'pending'
        && isValidString('where', 1, 200)
        && isValidString('when', 1, 100)
        && hasField('waveId');

      // Participants can update (confirm, decline, cancel, update lastMessage)
      allow update: if isParticipant(resource.data)
        // Cannot change participants or proposer
        && request.resource.data.userIds == resource.data.userIds
        && request.resource.data.proposerId == resource.data.proposerId;

      allow delete: if false;
    }

    // ═══════════════════════════════════════════
    // MESSAGES
    // ═══════════════════════════════════════════

    match /messages/{messageId} {
      // Read: accessible when active, confirmed, inactive, or completed
      allow read: if isAuthenticated()
        && isParticipant(getCollab(resource.data.collabId))
        && getCollab(resource.data.collabId).status in ['confirmed', 'active', 'inactive', 'completed'];

      // Write: only when active or confirmed
      allow create: if isAuthenticated()
        && request.resource.data.senderId == request.auth.uid
        && isParticipant(getCollab(request.resource.data.collabId))
        && getCollab(request.resource.data.collabId).status in ['confirmed', 'active']
        && isValidString('text', 1, 2000)
        && hasField('sentAt');

      // Sender can soft-delete their own messages
      allow update: if isAuthenticated()
        && resource.data.senderId == request.auth.uid
        // Can only update deletedAt and readAt
        && request.resource.data.text == resource.data.text
        && request.resource.data.senderId == resource.data.senderId
        && request.resource.data.collabId == resource.data.collabId;

      allow delete: if false;
    }

    // ═══════════════════════════════════════════
    // EVENTS
    // ═══════════════════════════════════════════

    match /events/{eventId} {
      // Any authenticated user can read active events (for discovery)
      allow read: if isAuthenticated();

      // Creator creates the event
      allow create: if isAuthenticated()
        && request.resource.data.creatorId == request.auth.uid
        && isValidString('name', 1, 32)
        && hasField('vibe')
        && hasField('expiresAt')
        && request.resource.data.status == 'active'
        && request.resource.data.attendeeIds.size() <= 50;

      // Creator can update (cancel, edit details)
      // Any authenticated user can join (add themselves to attendeeIds)
      allow update: if isAuthenticated()
        && (resource.data.creatorId == request.auth.uid
            || (
              // Non-creator can only add themselves to attendeeIds
              request.auth.uid in request.resource.data.attendeeIds
              && request.resource.data.attendeeIds.size() <= 50
              && request.resource.data.name == resource.data.name
              && request.resource.data.creatorId == resource.data.creatorId
            ));

      allow delete: if false;
    }

    // ═══════════════════════════════════════════
    // NOTIFICATIONS
    // ═══════════════════════════════════════════

    match /notifications/{notificationId} {
      // Users can only read their own notifications
      allow read: if isOwner(resource.data.userId);

      // Only Cloud Functions create notifications (not client)
      allow create: if false;

      // Users can mark their own notifications as read
      allow update: if isOwner(resource.data.userId)
        && hasField('readAt')
        // Can only update readAt, nothing else
        && request.resource.data.userId == resource.data.userId
        && request.resource.data.type == resource.data.type
        && request.resource.data.title == resource.data.title
        && request.resource.data.body == resource.data.body
        && request.resource.data.payload == resource.data.payload;

      allow delete: if false;
    }

    // ═══════════════════════════════════════════
    // REPORTS
    // ═══════════════════════════════════════════

    match /reports/{reportId} {
      // Reports are not readable by clients (admin-only via Admin SDK)
      allow read: if false;

      // Any authenticated user can create a report
      allow create: if isAuthenticated()
        && request.resource.data.reporterId == request.auth.uid
        && request.resource.data.reporterId != request.resource.data.reportedUserId
        && hasField('reportedUserId')
        && hasField('category')
        && hasField('createdAt')
        && request.resource.data.status == 'pending';

      // No client updates or deletes
      allow update: if false;
      allow delete: if false;
    }

    // ═══════════════════════════════════════════
    // BLOCKED USERS (subcollection)
    // ═══════════════════════════════════════════

    match /users/{uid}/blockedUsers/{blockedUserId} {
      // Owner can read their own blocked list
      allow read: if isOwner(uid);

      // Owner can block a user
      allow create: if isOwner(uid)
        && hasField('blockedAt');

      // Owner can unblock (delete the document)
      allow delete: if isOwner(uid);

      allow update: if false;
    }
  }
}
```

### 4.1 Security Rules: Rate Limiting Considerations

Firestore Security Rules do not natively support rate limiting. Rate limiting is handled at these levels:

1. **Cloud Functions**: Apply rate limiting in functions that create waves, check-ins, and messages. Use a `rateLimits` subcollection or cache in Firestore to track request frequency per user.
2. **App-level throttling**: The client debounces rapid taps on Wave/Send buttons.
3. **Firebase App Check**: Enforced to ensure requests come from legitimate app instances, not spoofed clients.

### 4.2 Security Rules: Admin Operations

Admin operations (hard deletes, data migrations, bulk updates) bypass security rules via the Firebase Admin SDK, used only in Cloud Functions and backend scripts. No admin operations are exposed to clients.

---

## 5. Cloud Functions

All Cloud Functions are written in TypeScript, deployed as Firebase Cloud Functions v2 (2nd gen), running on Node.js 20.

### 5.1 Wave Expiry Function

```
Name:           onWaveExpiry
Trigger:        Scheduled (Cloud Scheduler), every 5 minutes
Runtime:        Node.js 20, 256MB, 60s timeout
```

**Logic**:
1. Query `waves` where `status == 'sent'` AND `expiresAt <= now()`
2. Batch update matching documents: set `status = 'expired'`
3. Log count of expired waves

**Input**: None (scheduled)
**Output**: Log entry with count of expired waves
**Error handling**: Retry on transient Firestore errors (up to 3 retries). Log and alert on persistent failures. Idempotent -- re-running on already-expired waves is a no-op (status is already `expired`).

### 5.2 Check-In Safety-Net Expiry Function

```
Name:           onCheckInExpiry
Trigger:        Scheduled (Cloud Scheduler), every 30 minutes
Runtime:        Node.js 20, 256MB, 120s timeout
```

**Logic**:
1. Query `checkIns` where `status == 'active'` AND `expiresAt <= now()` (24-hour safety-net fallback)
2. For each expired check-in:
   a. Set `status = 'expired'` on the check-in document
   b. Decrement `activeCheckInCount` on the venue document (transaction)
   c. Clear `activeCheckInId` on the user document if it matches
3. Log count of expired check-ins

**Note**: This is a safety-net fallback for cases where the client's proximity re-validation (PRD 4.2.1) fails (e.g., app uninstalled while checked in). Primary checkout is proximity-based: the client performs a background proximity check every 15 minutes while checked in, and auto-checks out if the user is outside the venue footprint for 30 minutes.

**Input**: None (scheduled)
**Output**: Log entry with count
**Error handling**: Each check-in is processed independently; one failure does not block others. Failed items are logged and retried on next run.

### 5.3 Event Expiry Function

```
Name:           onEventExpiry
Trigger:        Scheduled (Cloud Scheduler), every 15 minutes
Runtime:        Node.js 20, 256MB, 60s timeout
```

**Logic**:
1. Query `events` where `status == 'active'` AND `expiresAt <= now()`
2. Batch update: set `status = 'expired'`
3. Log count

**Input**: None (scheduled)
**Output**: Log entry
**Error handling**: Same as wave expiry -- idempotent, retry-safe.

### 5.4 Wave Mutual Detection Function

```
Name:           onWaveCreated
Trigger:        Firestore onCreate on `waves/{waveId}`
Runtime:        Node.js 20, 256MB, 30s timeout
```

**Logic**:
1. Read the newly created wave document
2. Query for a reciprocal wave: `fromUserId == newWave.toUserId` AND `toUserId == newWave.fromUserId` AND `venueId == newWave.venueId` AND `status == 'sent'`
3. If reciprocal wave exists:
   a. Update both waves: `status = 'mutual'`, `mutualAt = serverTimestamp()`
   b. Create a notification for both users: type `wave_mutual`
   c. Create a spontaneous collab document:
      - origin: `'spontaneous'`
      - status: `'active'`
      - userIds: [both user IDs, sorted]
      - waveId: the mutual wave ID
      - expiresAt: serverTimestamp + 2 hours
      - chatId: same as collab document ID
   d. Create a `system_welcome` message in the chat:
      - collabId: new collab ID
      - senderId: `'system'`
      - type: `'system_welcome'`
      - text: "You and {name} are both at {venue}. Start chatting!"
4. If no reciprocal wave:
   a. Create a notification for `toUserId`: type `wave_received`
5. Send FCM push notification to recipient(s)

**Input**: New wave document data
**Output**: Updated wave documents, notification documents, FCM pushes, spontaneous collab + welcome message (on mutual)
**Error handling**: Transaction for mutual update to prevent race conditions. If FCM fails, notification document is still created (user sees it in-app).

### 5.4b Spontaneous Collab Lifecycle Function

```
Name:           onSpontaneousCollabLifecycle
Trigger:        Scheduled (Cloud Scheduler), every 5 minutes
Runtime:        Node.js 20, 256MB, 60s timeout
```

**Logic**:
1. Query all spontaneous collabs where `status == 'active'`
2. For each active spontaneous collab:
   a. Check if either user has checked out (query `checkIns` collection)
   b. Check if `expiresAt` has passed (2-hour cap)
   c. Check if 1hr 50min have elapsed (wind-down warning threshold)
3. Wind-down: If approaching expiry (10 min before) and no `system_wind_down` message yet:
   - Create `system_wind_down` message: "Heads up -- this connection will become read-only soon. Plan something for later?"
4. Inactivation: If either user checked out OR `expiresAt` passed:
   - Update collab: `status = 'inactive'`, `inactiveAt = serverTimestamp()`
   - Create `system_inactive` message: "This connection is now read-only. You can still plan something for later."
5. Plan nudge: If collab has been active for 30 min and no `system_plan_nudge` yet:
   - Create `system_plan_nudge` message: "Enjoying the conversation? Plan something for later -->"
6. Cleanup: Query inactive collabs where `inactiveAt + 24 hours` has passed:
   - Update status to `completed`

**Input**: None (scheduled)
**Output**: Updated collab documents, system messages
**Error handling**: Log failures per-collab, continue processing others. Transaction for status updates.

### 5.5 Notification Dispatch Function

```
Name:           onNotificationCreated
Trigger:        Firestore onCreate on `notifications/{notificationId}`
Runtime:        Node.js 20, 256MB, 30s timeout
```

**Logic**:
1. Read the notification document
2. Look up the recipient's `fcmToken` from `users/{userId}`
3. If token exists, send FCM push with:
   - `title`: notification.title
   - `body`: notification.body
   - `data`: notification.payload (for deep linking)
   - `image`: notification.imageUrl (rich notification)
4. If token is stale (FCM returns `messaging/registration-token-not-registered`), clear `fcmToken` on user document

**Input**: Notification document data
**Output**: FCM message sent
**Error handling**: Stale token cleanup. Log failures but do not retry (notification already persisted in Firestore for in-app display).

### 5.6 Collab Chat Message Sync Function

```
Name:           onMessageCreated
Trigger:        Firestore onCreate on `messages/{messageId}`
Runtime:        Node.js 20, 256MB, 30s timeout
```

**Logic**:
1. Read the new message
2. Update the parent collab document:
   - `lastMessageText = message.text` (truncated to 100 chars)
   - `lastMessageAt = message.sentAt`
3. Create a notification for the other participant: type `message_received`

**Input**: Message document data
**Output**: Updated collab document, notification document
**Error handling**: If collab update fails, message is still persisted. Notification creation is best-effort.

### 5.7 User Profile Denormalization Sync Function

```
Name:           onUserProfileUpdated
Trigger:        Firestore onUpdate on `users/{uid}`
Runtime:        Node.js 20, 512MB, 120s timeout
```

**Logic**:
1. Compare old and new document: check if `firstName` or `photoUrl` changed
2. If changed, batch update denormalized fields across:
   - Active check-ins where `userId == uid`
   - Active waves where `fromUserId == uid` or `toUserId == uid`
   - Active collabs where `uid` is in `userIds`
3. Process in batches of 500 documents

**Input**: Before/after user document
**Output**: Updated denormalized fields
**Error handling**: Batch processing with retry. If a batch fails, subsequent batches still execute. Eventual consistency is acceptable (stale name displayed briefly).

### 5.8 Venue Data Refresh Function

```
Name:           onVenueRefresh
Trigger:        Scheduled (Cloud Scheduler), daily at 03:00 UTC
Runtime:        Node.js 20, 512MB, 300s timeout
```

**Logic**:
1. Query venues where `lastRefreshedAt < 7 days ago`
2. For each stale venue:
   a. Call Google Places API with the venue's `placeId`
   b. Update venue document with fresh data (name, address, types, photo)
   c. Set `lastRefreshedAt = serverTimestamp()`
3. Process in batches of 50 (Google Places API rate limits)

**Input**: None (scheduled)
**Output**: Updated venue documents
**Error handling**: Per-venue error handling. If Google Places API returns 404 (venue closed), mark venue but do not delete (existing check-ins reference it). Rate limit compliance via batch delays.

### 5.9 Account Deletion Function

```
Name:           onAccountDeletion
Trigger:        HTTP callable (invoked from client settings)
Runtime:        Node.js 20, 512MB, 300s timeout
```

**Logic**:
1. Verify caller is the account owner
2. Soft-delete user document: set `deletedAt = serverTimestamp()`
3. Expire all active check-ins
4. Expire all active waves (sent and received)
5. Cancel all pending collabs
6. Delete photos from Cloud Storage
7. Revoke FCM token
8. Schedule Firebase Auth account deletion (30-day grace period)

**Input**: Authenticated user context
**Output**: Confirmation response
**Error handling**: All steps are idempotent. If partially complete, re-invocation completes remaining steps.

### 5.10 Hard Delete Cleanup Function

```
Name:           onHardDeleteCleanup
Trigger:        Scheduled (Cloud Scheduler), daily at 04:00 UTC
Runtime:        Node.js 20, 512MB, 300s timeout
```

**Logic**:
1. Query documents with `deletedAt < 30 days ago` across:
   - `users` (30 days)
   - `waves` (30 days after expiry)
   - `checkIns` (90 days after expiry)
   - `collabs` and related `messages` (90 days after soft delete)
   - `notifications` (90 days after creation)
2. Hard delete in batches of 500

**Input**: None (scheduled)
**Output**: Log of deleted document counts per collection
**Error handling**: Batch processing, per-batch retry. Idempotent.

### 5.11 Collab Reminder Function

```
Name:           onCollabReminder
Trigger:        Scheduled (Cloud Scheduler), every 5 minutes
Runtime:        Node.js 20, 256MB, 60s timeout
```

**Logic**:
1. Query `collabs` where `status == 'confirmed'` AND `when` is within the next 30-35 minutes (5-minute window to avoid duplicate sends)
2. For each matching collab, check if a `collab_reminder` notification already exists for this collab
3. If not, create a notification for both participants: type `collab_reminder`
4. Send FCM push to both users

**Input**: None (scheduled)
**Output**: Notification documents, FCM pushes
**Error handling**: Per-collab processing. If notification already exists, skip (idempotent).

### 5.12 Event Starting Soon Function

```
Name:           onEventReminder
Trigger:        Scheduled (Cloud Scheduler), every 5 minutes
Runtime:        Node.js 20, 256MB, 60s timeout
```

**Logic**:
1. Query `events` where `status == 'active'` AND `startsAt` is within the next 15-20 minutes
2. For each matching event, check if an `event_starting_soon` notification already exists
3. If not, create a notification for each user in `attendeeIds`: type `event_starting_soon`
4. Send FCM push to each attendee

**Input**: None (scheduled)
**Output**: Notification documents, FCM pushes
**Error handling**: Per-event processing. Idempotent via duplicate check.

### 5.13 User Block Function

```
Name:           onUserBlocked
Trigger:        Firestore onCreate on `users/{uid}/blockedUsers/{blockedUserId}`
Runtime:        Node.js 20, 256MB, 30s timeout
```

**Logic**:
1. Read the blocker UID and blocked UID from the document path
2. Expire all active waves between the two users (both directions): set `status = 'expired'`
3. Cancel any pending collabs between the two users: set `status = 'cancelled'`
4. No notification sent (blocking is invisible to the blocked user)

**Input**: New blockedUsers document
**Output**: Updated wave and collab documents
**Error handling**: Idempotent. Re-processing already-expired waves is a no-op.

### 5.14 Cloud Functions Summary

| Function | Trigger | Schedule | Timeout | Memory |
|---|---|---|---|---|
| `onWaveExpiry` | Scheduled | Every 5 min | 60s | 256MB |
| `onCheckInExpiry` | Scheduled | Every 30 min | 120s | 256MB |
| `onEventExpiry` | Scheduled | Every 15 min | 60s | 256MB |
| `onWaveCreated` | Firestore onCreate | -- | 30s | 256MB |
| `onNotificationCreated` | Firestore onCreate | -- | 30s | 256MB |
| `onMessageCreated` | Firestore onCreate | -- | 30s | 256MB |
| `onUserProfileUpdated` | Firestore onUpdate | -- | 120s | 512MB |
| `onVenueRefresh` | Scheduled | Daily 03:00 UTC | 300s | 512MB |
| `onAccountDeletion` | HTTP Callable | -- | 300s | 512MB |
| `onHardDeleteCleanup` | Scheduled | Daily 04:00 UTC | 300s | 512MB |
| `onCollabReminder` | Scheduled | Every 5 min | 60s | 256MB |
| `onEventReminder` | Scheduled | Every 5 min | 60s | 256MB |
| `onUserBlocked` | Firestore onCreate | -- | 30s | 256MB |
| `onSpontaneousCollabLifecycle` | Scheduled | Every 5 min | 60s | 256MB |
| `generateAgoraToken` | HTTP Callable | -- | 10s | 256MB |

---

## 6. Authentication & Authorization

### 6.1 Authentication Flow: Phone Verification

Roam uses Firebase Phone Auth exclusively. No email/password, no social login. This enforces one-account-per-phone-number and reduces fake accounts.

```
┌──────────┐         ┌──────────────┐         ┌──────────────┐
│  Client   │         │ Firebase Auth │         │  Roam Cloud  │
│  (Flutter)│         │              │         │  Functions   │
└─────┬─────┘         └──────┬───────┘         └──────┬───────┘
      │                      │                        │
      │  1. Enter phone      │                        │
      │  number (+1...)      │                        │
      │─────────────────────▶│                        │
      │                      │                        │
      │  2. Send SMS OTP     │                        │
      │◀─────────────────────│                        │
      │                      │                        │
      │  3. Enter 6-digit    │                        │
      │  OTP code            │                        │
      │─────────────────────▶│                        │
      │                      │                        │
      │  4. Verify OTP       │                        │
      │  Return AuthCredential                        │
      │◀─────────────────────│                        │
      │                      │                        │
      │  5. Sign in with     │                        │
      │  credential          │                        │
      │─────────────────────▶│                        │
      │                      │                        │
      │  6. Return User      │                        │
      │  (uid, phoneNumber)  │                        │
      │◀─────────────────────│                        │
      │                      │                        │
      │  7. Check if user    │                        │
      │  doc exists in       │                        │
      │  Firestore           │                        │
      │───────────────────────────────────────────────▶│
      │                      │                        │
      │  8a. New user:       │                        │
      │  → Create user doc   │                        │
      │  → Navigate to       │                        │
      │    onboarding        │                        │
      │                      │                        │
      │  8b. Existing user:  │                        │
      │  → Navigate to       │                        │
      │    Discover tab      │                        │
      │◀──────────────────────────────────────────────│
```

### 6.2 Session Management

- **Token type**: Firebase ID token (JWT), automatically managed by Firebase Auth SDK
- **Token lifetime**: 1 hour (Firebase default)
- **Token refresh**: Automatic via Firebase SDK. The SDK refreshes the token before expiry using the refresh token stored securely on device (Keychain on iOS, Keystore on Android)
- **Offline behavior**: Cached credentials allow offline Firestore reads. Token refresh requires network; Firestore SDK queues writes until reconnection
- **Multi-device**: Firebase Auth supports concurrent sessions. Each device gets its own FCM token. Only the most recently active device receives push notifications (last-write-wins on `fcmToken` field)

### 6.3 Token Refresh Strategy

```dart
// Firebase SDK handles token refresh automatically.
// For custom backend calls (if any), attach the ID token:

Future<String> getIdToken() async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) throw UnauthenticatedException();
  // forceRefresh: false → uses cached token if valid
  // Firebase SDK auto-refreshes when token is within 5 min of expiry
  return await user.getIdToken();
}
```

### 6.4 Account Deletion Flow

1. User navigates to Profile > Settings > Delete Account
2. Confirmation dialog warns about irreversible action
3. User re-authenticates (re-enter phone + OTP) for security
4. Client calls `onAccountDeletion` Cloud Function (HTTP callable)
5. Cloud Function soft-deletes user data (see Section 5.9)
6. Client signs out locally
7. After 30-day grace period, `onHardDeleteCleanup` permanently removes data
8. Firebase Auth account is deleted by scheduled function

### 6.5 Firebase App Check

Firebase App Check is enabled to verify that requests originate from legitimate app instances:

- **iOS**: DeviceCheck (production) / Debug provider (development)
- **Android**: Play Integrity (production) / Debug provider (development)
- **Enforcement**: Required for all Firestore, Cloud Functions, and Cloud Storage requests
- **Grace period**: 7 days after initial enforcement to handle app update rollout

---

## 7. Real-Time Architecture

### 7.1 Real-Time vs One-Time Reads

| Collection | Pattern | Rationale |
|---|---|---|
| `users` (own profile) | One-time read + local state | User controls their own data; no external changes to watch |
| `users` (other profiles) | One-time read | Viewed briefly; denormalized fields cover list views |
| `venues` | One-time read with refresh | Venue data is stable; refresh on pull-to-refresh |
| `checkIns` (at venue) | **Real-time stream** | Must show people arriving/leaving in real time |
| `waves` (received) | **Real-time stream** | New waves must appear immediately |
| `waves` (sent) | **Real-time stream** | Status changes (mutual) must appear immediately |
| `collabs` (list) | **Real-time stream** | Status changes and new messages update the list |
| `messages` (in chat) | **Real-time stream** | Chat must be real-time |
| `events` (at venue) | **Real-time stream** | Attendee count changes, new events |
| `notifications` | **Real-time stream** | Badge count and new notifications |

### 7.2 Listener Lifecycle Management

```
Screen Lifecycle          Listener Lifecycle
─────────────────         ──────────────────
BlocProvider created  →   BLoC constructor → subscribe to stream via emit.forEach
Screen visible        →   Listener active, receiving updates
Screen hidden         →   Listener remains active (BLoC still alive in widget tree)
BlocProvider disposed →   BLoC.close() → stream subscription auto-cancelled
Tab switch (shell)    →   BLoC stays alive (StatefulShellRoute preserves state)
App backgrounded      →   Firestore SDK pauses listeners after ~30s
App foregrounded      →   Firestore SDK resumes, syncs missed changes
```

**Rules**:
- Listeners are created in `BLoC._onStarted()` via `emit.forEach()`
- `emit.forEach` automatically cancels when the BLoC is closed
- Tab-level BLoCs (Discover, Waves, Collabs, Profile) live for the entire session
- Detail-level BLoCs (Venue Detail, Chat) are created/destroyed with their screen

### 7.3 Optimistic UI Patterns

Optimistic UI is used for user-initiated actions where the outcome is predictable:

| Action | Optimistic Behavior | Rollback on Failure |
|---|---|---|
| Send Wave | Wave appears in "Sent" list immediately | Remove from list, show error snackbar |
| Dismiss Wave | Wave disappears from list immediately | Re-add to list, show error snackbar |
| Confirm Collab | Status updates to "Confirmed" immediately | Revert to "Pending", show error snackbar |
| Send Message | Message appears in chat immediately | Mark message with error icon, offer retry |
| Check In | Navigate to venue detail immediately | Navigate back, show error snackbar |
| Join Event | Increment attendee count immediately | Decrement, show error snackbar |

**Implementation pattern** (in Cubit/BLoC):
```dart
// 1. Capture current state
// 2. Emit optimistic new state
// 3. Call repository
// 4. On failure: emit previous state + error
```

### 7.4 Conflict Resolution

Firestore's last-write-wins model is acceptable for Roam's use cases because:

- **Check-ins**: One active per user, enforced by transaction
- **Waves**: Status transitions are one-directional (`sent` -> `mutual` or `expired`), handled by Cloud Function transaction
- **Collabs**: Status transitions are guarded by Cloud Function or transaction (cannot go from `confirmed` back to `pending`)
- **Messages**: Append-only; no conflicts possible
- **Events**: Attendee array modifications use `FieldValue.arrayUnion()` / `FieldValue.arrayRemove()` which are conflict-safe

---

## 8. API Integration Design

### 8.1 Google Maps SDK Integration

**Usage**: Discover tab map rendering, venue pins, user location display.

```
┌─────────────────────────────────────────────┐
│              Discover Screen                │
│  ┌───────────────────────────────────────┐  │
│  │          GoogleMap Widget             │  │
│  │  - Custom venue pin markers          │  │
│  │  - Event pin markers                 │  │
│  │  - User location dot (no lat/lng     │  │
│  │    shared with backend)              │  │
│  │  - Camera position from user loc     │  │
│  └───────────────────────────────────────┘  │
│  ┌───────────────────────────────────────┐  │
│  │     Venue Bottom Sheet (on tap)      │  │
│  │  - Venue name, type, checked-in count│  │
│  │  - Check-in button (if within range) │  │
│  └───────────────────────────────────────┘  │
└─────────────────────────────────────────────┘
```

**Configuration**:
- API key restricted by package name (Android) and bundle ID (iOS)
- Map style: custom JSON style matching Roam brand
- Clustering: markers clustered when > 20 venues visible at current zoom
- Performance: map tiles cached by SDK; markers use lightweight BitmapDescriptor

### 8.2 Google Places API Integration

**Usage**: Venue search, venue detail, place autocomplete, venue data caching.

```dart
// Repository layer — never call Places API from UI
abstract class VenueRepository {
  /// Search venues near a location
  Future<List<VenueModel>> searchNearby({
    required double lat,
    required double lng,
    required double radiusMeters,
    String? type,         // restaurant, bar, cafe, etc.
  });

  /// Get venue details by Place ID
  Future<VenueModel> getVenueDetail(String placeId);

  /// Autocomplete venue search
  Future<List<PlacePrediction>> autocomplete(String query, {
    required double lat,
    required double lng,
  });
}
```

**Caching strategy**:
1. On first search, results are cached in Firestore `venues` collection
2. Subsequent queries check Firestore first; only call Places API for unknown venues
3. Venue data refreshed after 7 days via `onVenueRefresh` Cloud Function

**Proximity calculation**:
- User's device location (lat/lng) is used ONLY on-device to filter nearby venues
- Location is NEVER sent to Firestore or any backend
- "Nearby" is determined by comparing user's device location against venue `location` (GeoPoint) from Firestore
- Distance calculation uses Haversine formula on-device

**API cost management**:
- Nearby Search: ~$32 per 1000 requests. Cache aggressively.
- Place Details: ~$17 per 1000 requests. Cache in Firestore.
- Autocomplete: ~$2.83 per 1000 requests. Debounce 300ms in UI.
- Session tokens used for autocomplete to bundle requests into a single billing session.

### 8.3 Firebase Cloud Messaging (FCM)

**Usage**: Push notifications for waves, collabs, messages, and events.

```
Push Notification Types:
┌─────────────────────────┬──────────────────────────────┬──────────────┐
│ Type                    │ Content                      │ Deep Link    │
├─────────────────────────┼──────────────────────────────┼──────────────┤
│ wave_received           │ "{name} waved at you at      │ /waves       │
│                         │  {venue}"                    │              │
│ wave_mutual             │ "It's mutual! You and {name} │ /waves       │
│                         │  waved at {venue}"           │              │
│ collab_proposed         │ "{name} wants to meet:       │ /collabs     │
│                         │  {where}"                    │              │
│ collab_confirmed        │ "Collab confirmed with       │ /collabs/    │
│                         │  {name}!"                    │  {id}/chat   │
│ message_received        │ "{name}: {text preview}"     │ /collabs/    │
│                         │                              │  {id}/chat   │
│ event_nearby            │ "{event name} is happening   │ /discover/   │
│                         │  near you"                   │  event/{id}  │
│ collab_reminder         │ "Reminder: Collab with       │ /collabs/    │
│                         │  {name} in 30 minutes"       │  {id}        │
│ event_starting_soon     │ "{event name} starts in      │ /discover/   │
│                         │  15 minutes"                 │  event/{id}  │
└─────────────────────────┴──────────────────────────────┴──────────────┘
```

**Client setup**:
```dart
// 1. Request permission (iOS)
// 2. Get FCM token → save to users/{uid}.fcmToken
// 3. Listen for token refresh → update users/{uid}.fcmToken
// 4. Handle foreground messages → show in-app notification banner
// 5. Handle background/terminated tap → deep link via GoRouter
```

**Notification channels (Android)**:
- `waves` — Wave notifications (default sound)
- `collabs` — Collab notifications (default sound)
- `chat` — Message notifications (subtle sound)
- `events` — Event notifications (default sound)

### 8.4 Call/Video Integration

**Usage**: In-app voice and video calls between confirmed Collab partners. Available on Confirmed and Active Collabs only (PRD Section 4.7).

**Technology**: Agora SDK for WebRTC-based peer-to-peer voice and video.

**Architecture**:
- Agora App ID stored in Firebase Remote Config (not hardcoded)
- Channel name = `collab_{collabId}` (unique per collab, access-controlled)
- Agora token generated via Cloud Function `generateAgoraToken` (short-lived, scoped to channel + user)
- Client uses `agora_rtc_engine` Flutter package

**Cloud Function**:
```
Name:           generateAgoraToken
Trigger:        HTTP callable
Runtime:        Node.js 20, 256MB, 10s timeout
```

**Logic**:
1. Verify caller is authenticated and is a participant of the collab
2. Verify collab status is `confirmed` or `active`
3. Generate Agora RTC token with 1-hour TTL, scoped to `collab_{collabId}` channel
4. Return token and channel name

**Client Flow**:
1. User taps "Call" or "Video meet" on Collab Confirmed/Active screen
2. Client calls `generateAgoraToken` Cloud Function
3. Client joins Agora channel with token
4. Recipient receives FCM push notification with call data
5. Recipient opens app -> full-screen call UI with accept/decline
6. On accept, recipient calls `generateAgoraToken` and joins same channel

**Constraints**:
- Only 2 participants per channel (1:1 calls only in V1)
- No call recording
- Call duration: no limit
- Simultaneous calls: one call at a time per user (enforced client-side)

---

## 9. State Management Design

### 9.1 Per-Feature State Design

#### Auth Feature

```dart
// AuthCubit — simple state, no complex events
@injectable
class AuthCubit extends HydratedCubit<AuthState> {
  final AuthService _authService;
  AuthCubit(this._authService) : super(const AuthState.initial());
}

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.codeSent({required String verificationId}) = _CodeSent;
  const factory AuthState.verifying() = _Verifying;
  const factory AuthState.authenticated({required UserModel user}) = _Authenticated;
  const factory AuthState.unauthenticated() = _Unauthenticated;
  const factory AuthState.error(String message) = _Error;
}
```

**HydratedCubit**: Yes. Persists authenticated state so app skips auth screen on reopen.

#### Discover Feature

```dart
@injectable
class DiscoverBloc extends Bloc<DiscoverEvent, DiscoverState> {
  final VenueRepository _venueRepository;
  final CheckInRepository _checkInRepository;
}

@freezed
sealed class DiscoverEvent with _$DiscoverEvent {
  const factory DiscoverEvent.started() = _Started;
  const factory DiscoverEvent.mapMoved({required LatLngBounds bounds}) = _MapMoved;
  const factory DiscoverEvent.venueSelected(String venueId) = _VenueSelected;
  const factory DiscoverEvent.searchQueryChanged(String query) = _SearchQueryChanged;
}

@freezed
sealed class DiscoverState with _$DiscoverState {
  const factory DiscoverState({
    required List<VenueModel> venues,
    required List<EventModel> nearbyEvents,
    required bool isLoading,
    required String? error,
    required LatLng? userLocation,
  }) = _DiscoverState;
}
```

**HydratedCubit**: No (BLoC). Complex event mapping with `restartable()` for search debounce.

#### Venue Feature

```dart
@injectable
class VenueBloc extends Bloc<VenueEvent, VenueState> {
  final CheckInRepository _checkInRepository;
  final VenueRepository _venueRepository;
}

@freezed
sealed class VenueEvent with _$VenueEvent {
  const factory VenueEvent.started(String venueId) = _Started;
  const factory VenueEvent.refreshRequested() = _RefreshRequested;
}

@freezed
sealed class VenueState with _$VenueState {
  const factory VenueState.initial() = _Initial;
  const factory VenueState.loading() = _Loading;
  const factory VenueState.loaded({
    required VenueModel venue,
    required List<CheckInModel> activeCheckIns,
    required List<EventModel> activeEvents,
  }) = _Loaded;
  const factory VenueState.error(String message) = _Error;
}
```

**Real-time**: `activeCheckIns` uses `emit.forEach()` on a Firestore stream.

#### Check-In Feature

```dart
@injectable
class CheckInCubit extends Cubit<CheckInState> {
  final CheckInRepository _checkInRepository;
  final VenueRepository _venueRepository;
}

@freezed
sealed class CheckInState with _$CheckInState {
  const factory CheckInState.initial() = _Initial;
  const factory CheckInState.selectingVibe({required VenueModel venue}) = _SelectingVibe;
  const factory CheckInState.checkingIn() = _CheckingIn;
  const factory CheckInState.checkedIn({required CheckInModel checkIn}) = _CheckedIn;
  const factory CheckInState.error(String message) = _Error;
}
```

#### Waves Feature

```dart
@injectable
class WavesBloc extends Bloc<WavesEvent, WavesState> {
  final WaveRepository _waveRepository;
  final AuthService _authService;
}

@freezed
sealed class WavesEvent with _$WavesEvent {
  const factory WavesEvent.started() = _Started;
  const factory WavesEvent.waveSent({
    required String toUserId,
    required String venueId,
  }) = _WaveSent;
  const factory WavesEvent.waveDismissed(String waveId) = _WaveDismissed;
}

@freezed
sealed class WavesState with _$WavesState {
  const factory WavesState.initial() = _Initial;
  const factory WavesState.loading() = _Loading;
  const factory WavesState.loaded({
    required List<WaveModel> received,
    required List<WaveModel> sent,
    required List<WaveModel> mutual,
  }) = _Loaded;
  const factory WavesState.error(String message) = _Error;
}
```

**Real-time**: Streams for all three lists. HydratedCubit: No (BLoC needed for multiple event handlers).

#### Collabs Feature

```dart
@injectable
class CollabsBloc extends Bloc<CollabsEvent, CollabsState> {
  final CollabRepository _collabRepository;
}

@freezed
sealed class CollabsEvent with _$CollabsEvent {
  const factory CollabsEvent.started() = _Started;
  const factory CollabsEvent.spontaneousCollabCreated({
    required String collabId,
  }) = _SpontaneousCollabCreated;
  const factory CollabsEvent.collabProposed({
    required String toUserId,
    required String waveId,
    required String where,
    required String when,
    required String format,
    String? note,
  }) = _CollabProposed;
  const factory CollabsEvent.collabConfirmed(String collabId) = _CollabConfirmed;
  const factory CollabsEvent.collabDeclined(String collabId) = _CollabDeclined;
  const factory CollabsEvent.collabCancelled(String collabId) = _CollabCancelled;
}

@freezed
sealed class CollabsState with _$CollabsState {
  const factory CollabsState.initial() = _Initial;
  const factory CollabsState.loading() = _Loading;
  const factory CollabsState.loaded({
    required List<CollabModel> now,      // spontaneous active collabs
    required List<CollabModel> planned,  // confirmed/active planned collabs
    required List<CollabModel> recent,   // inactive collabs
    required List<CollabModel> past,     // completed/declined/cancelled
  }) = _Loaded;
  const factory CollabsState.error(String message) = _Error;
}
```

**Partitioning logic**: Collabs are partitioned by `origin` and `status`:
- `now`: `origin == 'spontaneous'` AND `status == 'active'`
- `planned`: `origin == 'planned'` AND `status in ['confirmed', 'active']`, plus `origin == 'planned'` AND `status == 'pending'`
- `recent`: `status == 'inactive'` (any origin)
- `past`: `status in ['completed', 'declined', 'cancelled']` (any origin)

```
```

#### Chat Feature

```dart
@injectable
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final MessageRepository _messageRepository;
  final CollabRepository _collabRepository;
}

@freezed
sealed class ChatEvent with _$ChatEvent {
  const factory ChatEvent.started(String collabId) = _Started;
  const factory ChatEvent.messageSent(String text) = _MessageSent;
  const factory ChatEvent.loadMore() = _LoadMore;
}

@freezed
sealed class ChatState with _$ChatState {
  const factory ChatState.initial() = _Initial;
  const factory ChatState.loading() = _Loading;
  const factory ChatState.loaded({
    required CollabModel collab,
    required List<MessageModel> messages,
    required bool hasMore,
    required bool isSending,
    required bool isReadOnly,  // true when collab status is inactive or completed
  }) = _Loaded;
  const factory ChatState.error(String message) = _Error;
}
```

When `isReadOnly` is true, the input field is disabled and the footer shows "This connection is now read-only".

**Real-time**: Messages stream via `emit.forEach()`. Paginated with cursor-based load-more.

#### Profile Feature

```dart
@injectable
class ProfileCubit extends HydratedCubit<ProfileState> {
  final UserRepository _userRepository;
  final AuthService _authService;
}

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _Initial;
  const factory ProfileState.loading() = _Loading;
  const factory ProfileState.loaded({required UserModel user}) = _Loaded;
  const factory ProfileState.error(String message) = _Error;
}
```

**HydratedCubit**: Yes. Profile data cached locally; shown immediately on app reopen.

#### Events Feature

```dart
@injectable
class EventsBloc extends Bloc<EventsEvent, EventsState> {
  final EventRepository _eventRepository;
}

@freezed
sealed class EventsEvent with _$EventsEvent {
  const factory EventsEvent.started(String venueId) = _Started;
  const factory EventsEvent.eventCreated({
    required String name,
    required String vibe,
    required String venueId,
    required DateTime expiresAt,
    String? description,
  }) = _EventCreated;
  const factory EventsEvent.eventJoined(String eventId) = _EventJoined;
  const factory EventsEvent.eventLeft(String eventId) = _EventLeft;
}

@freezed
sealed class EventsState with _$EventsState {
  const factory EventsState.initial() = _Initial;
  const factory EventsState.loading() = _Loading;
  const factory EventsState.loaded({required List<EventModel> events}) = _Loaded;
  const factory EventsState.error(String message) = _Error;
}
```

#### Notifications Feature

```dart
@injectable
class NotificationsCubit extends HydratedCubit<NotificationsState> {
  final NotificationRepository _notificationRepository;
}

@freezed
sealed class NotificationsState with _$NotificationsState {
  const factory NotificationsState.initial() = _Initial;
  const factory NotificationsState.loading() = _Loading;
  const factory NotificationsState.loaded({
    required List<NotificationModel> notifications,
    required int unreadCount,
  }) = _Loaded;
  const factory NotificationsState.error(String message) = _Error;
}
```

**HydratedCubit**: Yes. Notifications cached for instant display, then real-time stream updates.

#### Privacy Feature

```dart
@injectable
class PrivacyCubit extends HydratedCubit<PrivacyState> {
  final UserRepository _userRepository;
}

@freezed
sealed class PrivacyState with _$PrivacyState {
  const factory PrivacyState({
    required List<String> privacyFilter,  // vibe types the user wants to see
    required bool isLoading,
    required String? error,
  }) = _PrivacyState;
}
```

**HydratedCubit**: Yes. Privacy settings should be immediately available without network.

### 9.2 HydratedCubit Usage Summary

| Feature | State Manager | Hydrated? | Rationale |
|---|---|---|---|
| Auth | HydratedCubit | Yes | Skip auth screen on reopen |
| Discover | BLoC | No | Map state depends on live location; complex events |
| Venue | BLoC | No | Detail screen, created/destroyed per navigation |
| Check-In | Cubit | No | Short-lived flow, no persistence needed |
| Waves | BLoC | No | Real-time data, complex event handlers |
| Collabs | BLoC | No | Real-time data, multiple event handlers |
| Chat | BLoC | No | Real-time data, paginated, per-collab lifecycle |
| Profile | HydratedCubit | Yes | Show cached profile instantly on reopen |
| Events | BLoC | No | Real-time data per venue |
| Notifications | HydratedCubit | Yes | Show cached notifications immediately, then stream |
| Privacy | HydratedCubit | Yes | Settings must be available offline |

### 9.3 State Restoration Strategy

1. **App cold start**: HydratedCubit restores cached state from device storage (hydrated_bloc uses Hive under the hood)
2. **User sees cached data immediately** (profile, notifications, privacy settings)
3. **Real-time streams activate**: BLoCs start streaming, fresh data replaces cached data
4. **Cache invalidation**: HydratedCubit caches are overwritten whenever fresh data arrives from Firestore

### 9.4 Cross-Feature State Coordination

| Scenario | Coordination Method |
|---|---|
| Check-in changes affect Discover map | Both features read from `CheckInRepository`; Discover BLoC re-queries venues on check-in |
| Mutual wave enables Collab button | Waves BLoC emits mutual wave; Venue screen reads wave status from repository |
| New message updates Collabs list | `onMessageCreated` Cloud Function updates collab's `lastMessageText`; Collabs stream picks it up |
| Profile update affects all denormalized names | `onUserProfileUpdated` Cloud Function propagates; all streams pick up changes |

---

## 10. Error Handling Architecture

### 10.1 AppException Hierarchy

```dart
// core/errors/app_exception.dart
@freezed
sealed class AppException with _$AppException implements Exception {
  const factory AppException.network({String? message}) = NetworkException;
  const factory AppException.auth({String? message}) = AuthException;
  const factory AppException.notFound({String? message}) = NotFoundException;
  const factory AppException.permission({String? message}) = PermissionException;
  const factory AppException.validation({String? message}) = ValidationException;
  const factory AppException.server({String? message}) = ServerException;
  const factory AppException.cache({String? message}) = CacheException;
  const factory AppException.unknown({String? message, Object? cause}) = UnknownException;
}

// core/errors/failure.dart
@freezed
sealed class Failure with _$Failure {
  const factory Failure.network({required String message}) = NetworkFailure;
  const factory Failure.auth({required String message}) = AuthFailure;
  const factory Failure.notFound({required String message}) = NotFoundFailure;
  const factory Failure.permission({required String message}) = PermissionFailure;
  const factory Failure.validation({required String message}) = ValidationFailure;
  const factory Failure.server({required String message}) = ServerFailure;
  const factory Failure.unknown({required String message}) = UnknownFailure;

  factory Failure.fromException(Object e) {
    if (e is AppException) {
      return e.when(
        network: (msg) => Failure.network(message: msg ?? 'Network error'),
        auth: (msg) => Failure.auth(message: msg ?? 'Authentication error'),
        // ... map each case
      );
    }
    if (e is FirebaseException) {
      return Failure.server(message: e.message ?? 'Firebase error');
    }
    return Failure.unknown(message: e.toString());
  }
}
```

### 10.2 Error Propagation

```
Data Layer              Logic Layer              Presentation Layer
(Repository)            (BLoC/Cubit)             (Widget)
──────────────          ──────────────           ──────────────
try {                   onData: (data) =>        state.when(
  // Firestore call       State.loaded(data),      loaded: (data) =>
} catch (e) {           onError: (e, _) =>           DataList(data),
  throw AppException      State.error(               error: (msg) =>
    .fromFirebase(e);       Failure.from(e)),           ErrorView(msg),
}                                                  );
                                                 // BlocListener for
                                                 // snackbar side effect
```

**Rules**:
- Repositories catch platform exceptions, throw `AppException`
- BLoCs convert `AppException` to `Failure` (sealed class, UI-safe)
- Presentation layer never catches exceptions; it only renders states
- All Firebase-specific types are confined to the data layer

### 10.3 Retry Strategies

| Operation | Retry Strategy | Max Retries | Backoff |
|---|---|---|---|
| Firestore read | Auto-retry (SDK) | -- | SDK-managed |
| Firestore write | No auto-retry | 0 | User-initiated retry |
| Send Wave | Optimistic UI + manual retry | 1 (auto) | Immediate |
| Send Message | Optimistic UI + retry button | 0 (user-initiated) | -- |
| Google Places API | Exponential backoff | 3 | 1s, 2s, 4s |
| FCM token registration | Retry on app foreground | -- | -- |

### 10.4 Offline Error Handling

- Firestore SDK queues writes when offline; they sync automatically on reconnection
- BLoC states include a `isFromCache` flag (derived from Firestore snapshot metadata) to show stale-data indicators
- If a write fails after reconnection (e.g., security rule violation), the error surfaces via the stream's `onError`

---

## 11. Caching & Offline Strategy

### 11.1 Firestore Offline Persistence

```dart
// main.dart — enable on app init
await Firebase.initializeApp();
FirebaseFirestore.instance.settings = const Settings(
  persistenceEnabled: true,
  cacheSizeBytes: 100 * 1024 * 1024, // 100MB cache limit
);
```

**What works offline**:
- Reading previously fetched documents and query results
- Writing new documents (queued locally, synced on reconnection)
- Real-time listeners deliver cached data immediately, then sync

**What does NOT work offline**:
- First-time queries for data not in cache
- Server timestamp resolution (pending until sync)
- Security rule violations (detected only on server sync)

### 11.2 HydratedCubit Persistence

State classes that implement `toJson()` and `fromJson()` (via Freezed) are automatically persisted to local storage by `hydrated_bloc`. This provides:

- Instant state restoration on cold start
- No network dependency for showing cached data
- Automatic overwrite when fresh data arrives

**Persisted states**: Auth, Profile, Notifications, Privacy (see Section 9.2)

### 11.3 Google Places Data Caching

```
Request Flow:
1. UI requests venue search
2. Repository checks Firestore cache (venues collection)
3. If hit and lastRefreshedAt < 7 days: return cached data
4. If miss or stale: call Google Places API, cache result in Firestore
5. Return data to UI
```

**Cache invalidation**: `onVenueRefresh` Cloud Function refreshes stale venues daily.

### 11.4 Image Caching

All network images use `CachedNetworkImage`:

```dart
CachedNetworkImage(
  imageUrl: user.photoUrl,
  placeholder: (_, __) => const Skeleton.shade(child: CircleAvatar()),
  errorWidget: (_, __, ___) => const CircleAvatar(
    child: Icon(LucideIcons.user),
  ),
  cacheManager: DefaultCacheManager(), // disk cache, default 30 days
)
```

- **Memory cache**: LRU, 100 images max
- **Disk cache**: 30-day TTL, 500MB max
- **Placeholder**: Skeletonizer shimmer during load
- **Error**: Lucide icon fallback, never broken image

### 11.5 Cache Invalidation Summary

| Cache | Location | TTL | Invalidation Trigger |
|---|---|---|---|
| Firestore offline | Device | Unlimited (LRU eviction at 100MB) | SDK manages; explicit clear on logout |
| HydratedCubit state | Device (Hive) | Unlimited | Overwritten by fresh data; cleared on logout |
| Google Places data | Firestore | 7 days | `onVenueRefresh` Cloud Function |
| Network images | Device disk | 30 days | `CachedNetworkImage` manages; explicit clear on logout |
| Map tiles | Device | SDK-managed | Google Maps SDK manages |

---

## 12. Scalability Considerations

### 12.1 Firestore Read/Write Cost Optimization

| Optimization | Implementation |
|---|---|
| Denormalize list-view data | Store `userName`, `venueName` inline to avoid N+1 reads |
| Use `limit()` on all queries | Venue check-ins: limit 50. Messages: limit 30. Waves: limit 20 |
| Paginate with cursors | Messages use `startAfterDocument()` for infinite scroll |
| Avoid reading unchanged data | `docChanges` on snapshot to process only modified documents |
| Batch writes | Check-in creation batches: check-in doc + venue count + user activeCheckInId |
| Composite indexes | Every filtered+sorted query has a pre-built index (see Section 3) |

**Cost estimate** (per active user per day):
- ~50 reads (map load, venue details, wave list, collab list, notifications)
- ~10 writes (check-in, waves, messages, profile updates)
- ~20 listener snapshots (real-time streams)
- Estimated daily cost per user: ~$0.003

### 12.2 Query Design for Large Venue Populations

**Problem**: A popular venue could have 100+ checked-in users.

**Solution**:
- Query `checkIns` with `venueId` + `status == 'active'`, limit 50, ordered by `checkedInAt` DESC
- Apply vibe privacy filter on-device (not in query, to avoid needing an index per vibe combination)
- Show "50+ people here" when the query returns exactly 50 results
- Paginate if user scrolls past initial batch

### 12.3 Hot Collection Sharding

**Potential hot spots**:
- `venues.activeCheckInCount` at a viral venue (many concurrent increments)
- `notifications` during a burst event (many users get notified)

**Mitigation**:
- `activeCheckInCount`: Use distributed counters pattern if a venue exceeds 50 concurrent check-ins. For V1, simple increment/decrement is sufficient (Firestore handles ~1 write/second per document).
- `notifications`: Each notification is a separate document with auto-generated ID; no write contention.
- `events.attendeeIds`: Capped at 50 entries in the array. Beyond that, attendees are tracked only via check-ins at the event.

### 12.4 Rate Limiting

| Resource | Limit | Enforcement |
|---|---|---|
| Waves sent per user per hour | 20 | Cloud Function check before wave creation |
| Messages sent per user per minute | 30 | Cloud Function check before message creation |
| Check-ins per user per hour | 5 | Cloud Function check |
| Event creation per user per day | 3 | Cloud Function check |
| Account creation per phone number | 1 | Firebase Auth (built-in) |
| Places API calls per minute | 100 | Cloud Function batch queue |

---

## 13. Security Threat Model

### 13.1 Location Privacy

**Threat**: User's exact location exposed through the app.

**Mitigation**:
- User location (GPS lat/lng) is used ONLY on-device for map centering and proximity filtering
- Location is NEVER written to Firestore, sent to any API, or shared with other users
- Venue-level proximity only: "User X is at Venue Y" — never "User X is at 40.7128, -74.0060"
- Check-in records store `venueId`, not user coordinates
- No background location access; location used only when app is in foreground on the Discover tab

### 13.2 Check-In Spoofing Prevention

**Threat**: User checks into a venue they are not physically near.

**Mitigation** (V1):
- Device location is compared against venue location on-device before allowing check-in
- This is a soft enforcement (client-side). Determined users can spoof GPS.

**Mitigation** (V2):
- Server-side verification via Cloud Function: client sends device location hash with check-in request
- Venue proximity verification using Apple's DeviceCheck or Google Play Integrity attestation
- Community reporting for suspicious check-ins

**Acceptable risk for V1**: The social cost of fake check-ins is low (user won't be physically present, so real-world interaction won't happen). Honest users are protected because the app only facilitates in-person meetings.

### 13.3 Wave/Collab Manipulation

**Threat**: Automated wave spam, fake collabs, or harassment.

**Mitigation**:
- Rate limiting on waves (20/hour/user) enforced by Cloud Function
- Wave requires both users to be actively checked in at the same venue
- Collab requires a mutual wave (two-way consent before any meetup proposal)
- Block/report functionality (V1): user can dismiss waves; blocked users cannot send waves
- Firestore security rules prevent modifying other users' waves or collabs

### 13.4 Data Exfiltration Risks

**Threat**: Malicious user scrapes venue data, user profiles, or check-in patterns.

**Mitigation**:
- Firebase App Check prevents non-app requests
- User profiles show first name only, no last name, no email
- Check-in history is not queryable by other users (only active check-ins at a specific venue are visible)
- No bulk export API; all queries are scoped and limited
- `phoneNumber` field is not readable by other users (security rules allow read of profile but Cloud Function strips sensitive fields for other-user reads)

### 13.5 OWASP Mobile Top 10 Mitigation

| OWASP Risk | Mitigation |
|---|---|
| M1: Improper Platform Usage | Firebase SDK handles TLS, token management. App Check enforced. |
| M2: Insecure Data Storage | Sensitive data in Keychain (iOS) / Keystore (Android). No plaintext credentials. HydratedCubit stores non-sensitive state only. |
| M3: Insecure Communication | All Firebase connections use TLS 1.3. No custom HTTP endpoints. |
| M4: Insecure Authentication | Firebase Phone Auth with OTP. No custom auth. Token refresh via SDK. |
| M5: Insufficient Cryptography | No custom crypto. Firebase handles encryption at rest and in transit. |
| M6: Insecure Authorization | Firestore security rules enforce per-document authorization. No admin endpoints exposed to client. |
| M7: Client Code Quality | Static analysis via `flutter analyze`. No `print()` (AppLogger only). Freezed for type safety. |
| M8: Code Tampering | Firebase App Check detects modified apps. Code obfuscation via `--obfuscate` in release builds. |
| M9: Reverse Engineering | Dart AOT compilation provides baseline obfuscation. API keys restricted by package name/bundle ID. No secrets in client code. |
| M10: Extraneous Functionality | Debug-only features gated by `kDebugMode`. No test endpoints in production Firebase project. |

---

## 14. Infrastructure & Deployment

### 14.1 Firebase Project Structure

```
roam-dev          Development environment
├── Firestore     (dev data, unrestricted rules during development)
├── Auth          (test phone numbers configured)
├── Functions     (deployed from feature branches)
├── Storage       (test media)
└── App Check     (debug provider)

roam-staging      Pre-production environment
├── Firestore     (production rules, seeded test data)
├── Auth          (production phone verification)
├── Functions     (deployed from develop branch)
├── Storage       (production config, test media)
└── App Check     (enforced, debug provider for testers)

roam-prod         Production environment
├── Firestore     (production rules, production data)
├── Auth          (production phone verification)
├── Functions     (deployed from main branch only)
├── Storage       (production media)
└── App Check     (enforced, no debug provider)
```

### 14.2 Flutter Build Flavors

```dart
enum AppFlavor { dev, staging, prod }

// Each flavor uses a different Firebase project:
// flutter run --flavor dev --dart-define=FLAVOR=dev
// flutter run --flavor staging --dart-define=FLAVOR=staging
// flutter run --flavor prod --dart-define=FLAVOR=prod

// google-services.json (Android) and GoogleService-Info.plist (iOS)
// are per-flavor, stored in flavor-specific directories
```

### 14.3 Cloud Functions Deployment

```bash
# Development
firebase use roam-dev
firebase deploy --only functions

# Staging (from develop branch)
firebase use roam-staging
firebase deploy --only functions

# Production (from main branch, requires approval)
firebase use roam-prod
firebase deploy --only functions
```

**Deployment checklist**:
1. All Cloud Functions tests pass locally
2. `npm run lint` passes with zero warnings
3. Functions deployed to staging first
4. Staging verified with integration tests
5. Production deployment requires team lead approval
6. Monitor Cloud Functions logs for 30 minutes after production deploy

### 14.4 Firestore Backup Strategy

```
Automated daily backups via Cloud Scheduler + Cloud Function:

Schedule:       Daily at 02:00 UTC
Destination:    Cloud Storage bucket: gs://roam-prod-backups
Retention:      30 days (lifecycle policy on bucket)
Format:         Firestore export (binary, restorable)

Monthly full export:
Schedule:       1st of each month
Destination:    gs://roam-prod-backups/monthly/
Retention:      1 year

Restore procedure:
1. firebase firestore:import gs://roam-prod-backups/{date}/
2. Verify document counts match pre-backup state
3. Run integrity checks on critical collections
```

### 14.5 Monitoring and Alerting

| What | Tool | Alert Threshold |
|---|---|---|
| Cloud Functions errors | Cloud Monitoring | > 1% error rate over 5 min |
| Cloud Functions latency | Cloud Monitoring | p95 > 10s |
| Firestore read/write volume | Firebase Console | > 150% of baseline |
| Firestore security rule denials | Cloud Logging | > 10 per minute |
| FCM delivery failure | Firebase Console | > 5% failure rate |
| App crash rate | Firebase Crashlytics | > 0.1% crash-free sessions |
| Auth failures | Firebase Auth | > 20 failures per minute |
| Cloud Storage usage | Firebase Console | > 80% of quota |

**Logging**:
- Cloud Functions: structured JSON logs via `functions.logger`
- All logs include `userId` (hashed), `functionName`, `duration`, `status`
- Sensitive data (phone numbers, message content) is NEVER logged
- Log retention: 30 days in Cloud Logging

### 14.6 CI/CD Pipeline

```
┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐
│  Push to  │     │  GitHub   │     │  Build    │     │ Deploy   │
│  Branch   │────▶│  Actions  │────▶│  & Test   │────▶│  (auto)  │
└──────────┘     └──────────┘     └──────────┘     └──────────┘

Feature branch:
  1. flutter analyze (must pass)
  2. flutter test (must pass)
  3. build_runner (verify generated files up-to-date)
  4. PR check: no analyzer warnings

develop branch (merge):
  1. All feature branch checks
  2. flutter build ios --release (verify builds)
  3. flutter build appbundle --release (verify builds)
  4. Deploy Cloud Functions to roam-staging
  5. Deploy to TestFlight (iOS) + Internal track (Android)

main branch (release):
  1. All develop checks
  2. Deploy Cloud Functions to roam-prod
  3. Deploy to App Store (iOS) + Production track (Android)
  4. Phased rollout: 10% → 25% → 50% → 100%
```

---

## Appendix A: Firestore Indexes (Complete)

```json
{
  "indexes": [
    {
      "collectionGroup": "checkIns",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "venueId", "order": "ASCENDING"},
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "checkedInAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "checkIns",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "userId", "order": "ASCENDING"},
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "checkedInAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "checkIns",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "eventId", "order": "ASCENDING"},
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "checkedInAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "checkIns",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "expiresAt", "order": "ASCENDING"}
      ]
    },
    {
      "collectionGroup": "waves",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "toUserId", "order": "ASCENDING"},
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "createdAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "waves",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "fromUserId", "order": "ASCENDING"},
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "createdAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "waves",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "fromUserId", "order": "ASCENDING"},
        {"fieldPath": "toUserId", "order": "ASCENDING"},
        {"fieldPath": "venueId", "order": "ASCENDING"},
        {"fieldPath": "status", "order": "ASCENDING"}
      ]
    },
    {
      "collectionGroup": "waves",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "venueId", "order": "ASCENDING"},
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "createdAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "waves",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "expiresAt", "order": "ASCENDING"}
      ]
    },
    {
      "collectionGroup": "collabs",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "userIds", "arrayConfig": "CONTAINS"},
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "updatedAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "collabs",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "userIds", "arrayConfig": "CONTAINS"},
        {"fieldPath": "deletedAt", "order": "ASCENDING"},
        {"fieldPath": "lastMessageAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "messages",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "collabId", "order": "ASCENDING"},
        {"fieldPath": "deletedAt", "order": "ASCENDING"},
        {"fieldPath": "sentAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "messages",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "collabId", "order": "ASCENDING"},
        {"fieldPath": "senderId", "order": "ASCENDING"},
        {"fieldPath": "readAt", "order": "ASCENDING"},
        {"fieldPath": "sentAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "events",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "expiresAt", "order": "ASCENDING"}
      ]
    },
    {
      "collectionGroup": "events",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "venueId", "order": "ASCENDING"},
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "startsAt", "order": "ASCENDING"}
      ]
    },
    {
      "collectionGroup": "events",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "creatorId", "order": "ASCENDING"},
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "createdAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "notifications",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "userId", "order": "ASCENDING"},
        {"fieldPath": "readAt", "order": "ASCENDING"},
        {"fieldPath": "createdAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "notifications",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "userId", "order": "ASCENDING"},
        {"fieldPath": "createdAt", "order": "DESCENDING"}
      ]
    },
    {
      "collectionGroup": "venues",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "types", "arrayConfig": "CONTAINS"},
        {"fieldPath": "activeCheckInCount", "order": "DESCENDING"}
      ]
    }
  ],
  "fieldOverrides": []
}
```

---

## Appendix B: Glossary

| Term | Definition |
|---|---|
| **Roam** | The app. "For all the people within reach." |
| **Check-In** | User declares they are at a specific venue. One active check-in at a time. |
| **Vibe** | Mood/intent tag set during check-in (e.g., "Chill", "Working", "Social", "Adventurous"). |
| **Wave** | Expression of interest from one user to another at the same venue. |
| **Mutual Wave** | Both users have waved at each other. Unlocks Collab proposal. |
| **Collab** | A proposed or confirmed plan to meet in person. |
| **Chat** | Messaging channel unlocked when a Collab is confirmed. |
| **Privacy Filter** | User setting that controls which vibes of other users are visible to them. |
| **Venue** | A physical place (restaurant, bar, park, etc.) identified by Google Place ID. |
| **Event** | A user-created social gathering at a venue with an expiry time. |

---

*End of System Design Document*
