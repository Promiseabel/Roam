# Roam Architecture Reference

## Feature-First BLoC Architecture

```
lib/
  main.dart             # Firebase init, DI init, HydratedBloc storage init
  app.dart              # MaterialApp.router, GoRouter, MultiBlocProvider
  injection.dart        # get_it configureDependencies()
  core/                 # Shared types, services, errors, constants
  shared/               # Theme, reusable widgets, extensions
    theme/              # ColorTokens, BrandGradient, AppTextTheme, AppTheme, ComponentThemes
    extensions/         # Context extensions (context.theme, context.colorScheme)
    widgets/            # Reusable cross-feature widgets
  features/             # 11 feature modules (self-contained)
```

## Layer Rules

```
Presentation  →  Logic  →  Data  →  Firebase
(Widgets)       (BLoC)    (Repo)   (Firestore/Auth/Storage)
```

- **No Firebase imports in logic layer** -- logic stays pure Dart
- **No direct cross-feature imports** -- go through `core/` or `shared/`
- **core/ and shared/ never import from features/**

## Feature Modules (11)

| Module | Purpose |
|---|---|
| `onboarding/` | Phone auth, name+photo, vibe selection, permissions |
| `discover/` | Map view, venue pins, event pins, search, FAB |
| `check_in/` | Proximity-gated check-in, single active enforcement |
| `venue/` | Venue detail, people list, vibe picker, wave buttons |
| `events/` | Event creation, event detail, venue+event merging |
| `waves/` | Wave send/receive, waves list, mutual wave screen |
| `collabs/` | Collab propose/confirm/decline, collabs list |
| `chat/` | Chat messages (locked until collab confirmed) |
| `profile/` | User profile, edit profile, banner picker |
| `notifications/` | FCM handling, notification settings |
| `privacy/` | Wave filter settings, blocked users |

## Per-Feature Structure

```
features/<name>/
  data/
    models/          # Freezed models + fromFirestore/toFirestore
    repositories/    # Abstract interface + Firestore implementation
  logic/             # BLoC or HydratedCubit + events + states
  presentation/
    screens/         # StatelessWidget + BlocBuilder
    widgets/         # Feature-specific widgets + skeleton layouts
```

## Cross-Feature Coordination

1. **Shared repository** in `core/` -- both features depend on it
2. **BLoC-to-BLoC StreamSubscription** -- never direct reference
3. **Event bus via DI** -- lightweight event stream in get_it

## Dependency Injection

- **Pattern**: `injectable` + `get_it`
- `@injectable` -- factory (new instance each time)
- `@lazySingleton` -- singleton (created on first use)
- `@preResolve` -- async singleton (resolved at startup)
- `@LazySingleton(as: WaveRepository)` -- bind impl to interface

```dart
// Providing to widget tree:
BlocProvider(
  create: (_) => getIt<WavesBloc>()..add(const WavesEvent.started()),
  child: const WavesScreen(),
)
```

## Navigation

**GoRouter** with `StatefulShellRoute.indexedStack` for 4 tabs:

| Index | Tab | Screen | Purpose |
|---|---|---|---|
| 0 | Discover | `DiscoverScreen` | Map with venue/event pins, search, FAB |
| 1 | Waves | `WavesListScreen` | Incoming and sent waves |
| 2 | Collabs | `CollabsListScreen` | Active, pending, past collabs |
| 3 | Profile | `ProfileScreen` | Photo, banner, name, vibes, settings |

### All Routes

```
/auth                           Phone verification
/onboarding                     Name, photo, vibes, permissions
/discover                       Tab 1: Map (default/home)
/discover/venue/:venueId        Venue detail
/discover/event/:eventId        Event detail
/waves                          Tab 2: Waves list
/waves/mutual/:waveId           Mutual wave celebration
/collabs                        Tab 3: Collabs list
/collabs/:collabId              Collab detail
/collabs/:collabId/chat         Chat (locked until confirmed)
/collabs/propose/:waveId        Propose a Collab
/profile                        Tab 4: Profile
/profile/edit                   Edit profile
/profile/privacy                Privacy settings
/profile/notifications          Notification settings
/profile/blocked                Blocked users
```

## Theme Files (`lib/shared/theme/`)

| File | Class | Purpose |
|---|---|---|
| `color_tokens.dart` | `ColorTokens` | Semantic color constants — all brand colors as static `Color` fields |
| `brand_gradient.dart` | `BrandGradient` | Brand gradient (`LinearGradient`) + `gradientText()` shader helper |
| `text_theme.dart` | `AppTextTheme` | Material `TextTheme` — Syne for display/headline, DMSans for body/title/label, SpaceMono for `labelSmall` |
| `app_theme.dart` | `AppTheme` | `darkTheme()` and `lightTheme()` built with FlexColorScheme, applies `AppTextTheme` and `ComponentThemes` |
| `component_themes.dart` | `ComponentThemes` | Per-component overrides: buttons (pill/StadiumBorder), cards (16r), chips, inputs (12r), appbar, bottom sheet (24r), bottom nav |

All classes are `abstract final` (no instantiation). Dark theme is primary.

## Firestore Collections (9 + 1 subcollection)

| Collection | Purpose | Key Fields |
|---|---|---|
| `users` | Profiles, privacy prefs | uid, firstName, photoUrl, bannerUrl, vibes[], privacyFilter |
| `venues` | Google Places cache | placeId, name, location, types, activeCheckInCount |
| `checkIns` | Active check-ins | userId, venueId, eventId?, vibe, checkedInAt, expiresAt |
| `waves` | Wave interactions | fromUserId, toUserId, venueId, status, createdAt, expiresAt |
| `collabs` | Collab plans | userIds[], where, when, note, format, status, chatId |
| `messages` | Chat messages | collabId, senderId, text, sentAt |
| `events` | User-created events | creatorId, venueId?, name, vibe, radius, visibility, expiresAt |
| `notifications` | Notification log | userId, type, payload, readAt |
| `reports` | User reports | reporterId, reportedUserId, reason, status |
| `users/{uid}/blockedUsers` | Blocked user IDs | (subcollection) |

## Data Flow

```
Firestore Stream → Repository → HydratedCubit → BlocBuilder → Widget
```

HydratedCubit persists state locally. User sees cached data on app reopen, then live data streams in.

## Key Business Rules

- **One active check-in** per user. New check-in soft-deletes the previous.
- **Wave TTL**: 2 hours. Cloud Function soft-deletes expired waves every 15min.
- **Chat gating**: Chat locked until `collab.status == confirmed` or `active`.
- **Event auto-expiry**: Cloud Function soft-deletes at `expiresAt` every 15min.
- **Soft deletes only**: Never hard-delete. Use `deletedAt`/`deletedBy` fields.
- **Server timestamps**: Always `FieldValue.serverTimestamp()`, never `DateTime.now()` for writes.
- **No exact location shared**: Venue-level proximity only.
- **Vibe privacy filter**: Check sender's vibe against recipient's `privacyFilter` before showing Wave button.
- **Batch writes max 499** (Firestore limit).

## Cloud Functions (Firebase, Node.js v2)

| Function | Trigger | Purpose |
|---|---|---|
| `onWaveExpiry` | Scheduled (15min) | Soft-delete waves past 2hr TTL |
| `onWaveMutualDetection` | Firestore onCreate (waves) | Detect mutual waves, update both docs, notify |
| `onEventExpiry` | Scheduled (15min) | Soft-delete expired events |
| `onCheckInExpiry` | Scheduled (1hr) | Safety-net 24hr expiry for stale check-ins |
| `onNotificationDispatch` | Firestore onCreate (notifications) | Send FCM push |
| `onMessageSync` | Firestore onCreate (messages) | Update collab lastMessage, trigger notification |
| `onCollabReminder` | Scheduled (5min) | 30-min-before reminders for confirmed collabs |
| `onProfileDenormalization` | Firestore onUpdate (users) | Sync denormalized user data |
| `onAccountDeletion` | HTTP callable | GDPR-compliant account + data deletion |
| `onUserBlocked` | Firestore onCreate (blockedUsers) | Clean up waves/collabs between blocked users |

## App Constants (from `AppConstants`)

| Constant | Value |
|---|---|
| `waveTtl` | 2 hours |
| `checkInSafetyNetTtl` | 24 hours |
| `maxVibes` | 4 |
| `maxFirstNameLength` | 20 |
| `maxBioLength` | 150 |
| `maxMessageLength` | 2000 |
| `maxCollabNoteLength` | 280 |
| `maxEventNameLength` | 32 |
| `maxEventAttendees` | 50 |
| `minEventRadius` | 25m |
| `maxEventRadius` | 500m |
| `proximityCheckInterval` | 15 minutes |

## Firebase Infrastructure

### Project

- **Project ID**: `roam-68cc8`
- **Config generated to**: `lib/firebase_options.dart` (via FlutterFire CLI)
- **Config file**: `firebase.json` (root) -- defines rules paths, emulator ports, platform app IDs

### Key File Locations

| File | Purpose |
|---|---|
| `firebase.json` | Project config: rules paths, emulator ports, platform bindings |
| `firebase/firestore.rules` | Firestore security rules |
| `firebase/firestore.indexes.json` | Composite query indexes |
| `firebase/storage.rules` | Cloud Storage security rules |
| `lib/firebase_options.dart` | Generated platform options (never edit manually) |

### Emulators

Local development uses Firebase emulators. Ports match `firebase.json`:

| Service | Port |
|---|---|
| Auth | 9099 |
| Firestore | 8080 |
| Storage | 9199 |
| Functions | 5001 |
| Emulator UI | 4000 |

Start emulators: `firebase emulators:start`
Emulator UI dashboard: `http://localhost:4000`

### EmulatorService Pattern

`EmulatorService` (`lib/core/services/emulator_service.dart`) connects the app to local emulators when the `USE_EMULATORS` dart-define is `true`:

```dart
// Enabled via: --dart-define=USE_EMULATORS=true
const _useEmulators = bool.fromEnvironment('USE_EMULATORS');
```

- Automatically selects the correct host (`10.0.2.2` for Android emulator, `localhost` for iOS simulator)
- Called once in `main()` after `Firebase.initializeApp()` and before any Firebase usage
- Connects Auth, Firestore, and Storage emulators

### Deploy Commands

```bash
firebase deploy --only firestore:rules    # Security rules
firebase deploy --only firestore:indexes  # Composite indexes
firebase deploy --only functions          # Cloud Functions
firebase deploy --only storage            # Storage rules
```

## Performance Targets

| Metric | Target |
|---|---|
| Map pin load | < 1.5s |
| Wave delivery | < 500ms |
| Check-in propagation | < 3s |
| Chat message delivery | < 1s |
| App cold start | < 2s |
| Scroll | 60 FPS |
| Memory | < 150MB baseline |
| App size | < 50MB |
