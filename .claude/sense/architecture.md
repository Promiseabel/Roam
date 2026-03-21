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
| `collabs/` | Spontaneous collabs (auto on mutual wave), planned collabs (propose/confirm/decline), collabs list |
| `chat/` | Chat messages (immediate on spontaneous collab, locked until confirmed on planned, read-only on inactive) |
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

**Source**: `lib/app.dart` (router, transitions, auth guard), `lib/shared/widgets/app_shell.dart` (bottom nav shell)

### Router Structure

`GoRouter` with a `StatefulShellRoute.indexedStack` for the 4 main tabs. Each tab branch preserves its own navigation stack independently. The shell is wrapped by `AppShell`, which provides the persistent `BottomNavigationBar`.

- **Root navigator key**: `rootNavigatorKey` (global, accessible from `main.dart` for MCP tools)
- **Initial location**: `/discover`
- **Auth guard**: `_authGuard` redirect -- currently a no-op stub returning `null`, with TODO to wire `AuthCubit` (see SDD 4.2 for full logic)

### Tab Branches (StatefulShellRoute.indexedStack)

| Index | Tab | Root Route | Screen | Icon |
|---|---|---|---|---|
| 0 | Discover | `/discover` | `DiscoverScreen` | `LucideIcons.compass` |
| 1 | Waves | `/waves` | `WavesListScreen` | `LucideIcons.activity` |
| 2 | Collabs | `/collabs` | `CollabsListScreen` | `LucideIcons.users` |
| 3 | Profile | `/profile` | `ProfileScreen` | `LucideIcons.user` |

Tab root pages use `NoTransitionPage` (no animation on tab switch). Bottom nav: Ink bg, Coral selected, Silver unselected.

### AppShell (`lib/shared/widgets/app_shell.dart`)

Wraps `StatefulNavigationShell` in a `Scaffold` with `BottomNavigationBar`. Re-tapping the active tab resets it to the branch root (`initialLocation: index == navigationShell.currentIndex`). ValueKey: `bottom_nav`.

### All Registered Routes (from `allRoutePaths` in `app.dart`)

**Onboarding** (outside shell -- no bottom nav, full-screen modal transition):
```
/onboarding/phone         PhoneAuthScreen
/onboarding/profile       NamePhotoScreen
/onboarding/vibes         VibeSelectionScreen
/onboarding/permissions   PermissionsScreen
```

**Branch 0 -- Discover**:
```
/discover                       DiscoverScreen (tab root, NoTransitionPage)
/discover/venue/:venueId        VenueDetailScreen (slide transition, root navigator)
/discover/event/:eventId        EventDetailScreen (slide transition, root navigator)
```

**Branch 1 -- Waves**:
```
/waves                          WavesListScreen (tab root, NoTransitionPage)
/waves/sent/:waveId             WaveSentScreen (slide transition, root navigator)
/waves/mutual/:waveId           MutualWaveScreen (slide transition, root navigator)
```

**Branch 2 -- Collabs**:
```
/collabs                        CollabsListScreen (tab root, NoTransitionPage)
/collabs/propose/:waveId        CollabProposeScreen (slide transition, root navigator)
/collabs/incoming/:collabId     CollabIncomingScreen (slide transition, root navigator)
/collabs/confirmed/:collabId    CollabConfirmedScreen (slide transition, root navigator)
/collabs/:collabId/chat         ChatScreen (slide transition, root navigator)
```

**Branch 3 -- Profile**:
```
/profile                        ProfileScreen (tab root, NoTransitionPage)
/profile/edit                   EditProfileScreen (slide transition, root navigator)
/profile/notifications          NotificationSettingsScreen (slide transition, root navigator)
/profile/privacy                PrivacyScreen (slide transition, root navigator)
/profile/blocked                BlockedUsersScreen (slide transition, root navigator)
```

### Transition Types

| Transition | Used For | Spec |
|---|---|---|
| `NoTransitionPage` | Tab root screens | No animation on tab switch |
| `_buildSlideTransition` | Detail/push routes | Horizontal slide-in from right, spring physics (stiffness 280, damping 24) via `_SpringCurve` |
| `_buildFullScreenModal` | Onboarding screens | Vertical slide-up from bottom, 300ms `Curves.easeOut` |

All detail routes use `parentNavigatorKey: rootNavigatorKey` so they render full-screen above the shell (hiding the bottom nav).

### Auth Guard (Implemented)

`_authGuard` uses `getIt<AuthCubit>().state` (not `context.read`) because GoRouter's redirect fires before the widget tree builds. Logic:
1. `unauthenticated` and not on `/onboarding/*` → redirect to `/onboarding/phone`
2. `authenticated` but `!user.isOnboarded` and not on `/onboarding/*` → redirect to `/onboarding/profile`
3. `authenticated` and `user.isOnboarded` and on `/onboarding/*` → redirect to `/discover`
4. `initial`, `codeSent`, `verifying`, `error` → no redirect (let current screen handle)

### Placeholder Screens

All screens are implemented in their respective feature `presentation/screens/` directories. Current placeholders to watch for during implementation:
- `lib/features/discover/presentation/screens/discover_screen.dart`
- `lib/features/waves/presentation/screens/waves_list_screen.dart`
- `lib/features/collabs/presentation/screens/collabs_list_screen.dart`
- `lib/features/profile/presentation/screens/profile_screen.dart`

### MCP Navigation

The MCP `navigate_to_route` tool uses the `router` instance (exported from `app.dart`) to call `router.go(path)`. The `list_routes` tool returns `allRoutePaths` (also from `app.dart`). Both require the app running in debug mode with `--dart-define=ENABLE_MCP_TOOLS=true`.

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
| `collabs` | Collab plans | userIds[], where, when, note, format, status, chatId, origin, inactiveAt, expiresAt, parentCollabId |
| `messages` | Chat messages | collabId, senderId, text, sentAt, type (text, image, system, system_welcome, system_wind_down, system_inactive, system_plan_nudge) |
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
- **Chat gating**: `active` = chat open, `inactive` = read-only, `pending`/`declined`/`cancelled` = locked, `completed` = read-only.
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
| `onWaveMutualDetection` | Firestore onCreate (waves) | Detect mutual waves, update both docs, notify, and auto-create spontaneous collab with welcome system messages |
| `onEventExpiry` | Scheduled (15min) | Soft-delete expired events |
| `onCheckInExpiry` | Scheduled (1hr) | Safety-net 24hr expiry for stale check-ins |
| `onNotificationDispatch` | Firestore onCreate (notifications) | Send FCM push |
| `onMessageSync` | Firestore onCreate (messages) | Update collab lastMessage, trigger notification |
| `onCollabReminder` | Scheduled (5min) | 30-min-before reminders for confirmed collabs |
| `onProfileDenormalization` | Firestore onUpdate (users) | Sync denormalized user data |
| `onAccountDeletion` | HTTP callable | GDPR-compliant account + data deletion |
| `onUserBlocked` | Firestore onCreate (blockedUsers) | Clean up waves/collabs between blocked users |
| `onSpontaneousCollabLifecycle` | Scheduled (5min) | Check spontaneous collab expiry (check-out, 2hr cap), send wind-down messages, transition to inactive |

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

## Venue Data Layer (Session 2.1)

### Google Places API Integration

The venue data layer uses a **Firestore-first caching strategy** with Google Places API as the data source:

```
Request Flow:
1. UI requests venue search
2. Repository checks Firestore cache (venues collection)
3. If hit and lastRefreshedAt < 7 days: return cached data
4. If miss or stale: call Google Places API, cache result in Firestore
5. Return data to UI
```

**Key files:**
- `lib/core/constants/api_constants.dart` — Places API URL, search radius, place types, timeouts
- `lib/core/services/api_client.dart` — `@lazySingleton` Dio client with logging interceptor
- `lib/core/services/location_service.dart` — `@lazySingleton` device location + distance calculations
- `lib/features/discover/data/models/venue_model.dart` — `@freezed` VenueModel with Firestore converters + Haversine
- `lib/features/discover/data/models/map_pin_data.dart` — Lightweight pin data for map rendering
- `lib/features/discover/data/models/venue_preview.dart` — Bottom sheet preview data
- `lib/features/discover/data/models/place_prediction.dart` — Autocomplete predictions
- `lib/features/discover/data/repositories/venue_repository.dart` — Abstract interface
- `lib/features/discover/data/repositories/venue_repository_impl.dart` — `@LazySingleton(as: VenueRepository)` implementation

### API Key Configuration

Google Places API key loaded via dart-define (never hardcoded):
```bash
--dart-define=PLACES_API_KEY=<key>
```

### VenueModel Firestore Pattern

Uses extension methods for Firestore conversion (not factory constructors):
```dart
extension VenueModelFirestore on VenueModel {
  static VenueModel fromFirestore(DocumentSnapshot doc) { ... }
  Map<String, dynamic> toCreateMap() { ... }  // serverTimestamp for all timestamps
  Map<String, dynamic> toUpdateMap() { ... }  // updates name/address/types/photo, refreshes timestamps
  double distanceFrom(double lat, double lng) { ... }  // Haversine formula
}
```

### Caching Details

- `searchNearby()` — checks cache first (radius-based bounds query), falls back to API, batch-caches results
- `getVenueDetail()` — checks cache first, falls back to API, caches single venue
- `autocomplete()` — always calls API (no caching), uses session tokens for billing
- `getVenuesInBounds()` — Firestore only, latitude range query + in-memory longitude filter
- `cacheVenue()` — set with merge (upsert pattern)
- Cache freshness: 7-day window (`ApiConstants.venueRefreshInterval`)

### Privacy: User Location

- User lat/lng is **device-only** — NEVER written to Firestore
- Used only for: nearby search parameters, distance calculations, proximity checks
- Venue `location` (GeoPoint) is the only location stored in Firestore

## Discover Map Screen (Session 2.2)

### DiscoverBloc (Bloc, not Cubit)

Uses `Bloc<DiscoverEvent, DiscoverState>` with Freezed events. Registered as `@injectable` (factory).

**Events**: `started`, `mapMoved(LatLngBounds)`, `venueSelected(String)`, `searchQueryChanged(String)`

**State**: Single Freezed class (NOT sealed variants) — venues, pins, autocompleteResults, isLoading, error, userLat, userLng, selectedVenueId. This flat structure keeps the map rendered while sub-operations happen in the background.

**Transformers**: `restartable()` from `bloc_concurrency` for `mapMoved` and `searchQueryChanged` — cancels previous handler when a new event arrives. Search also has explicit 300ms debounce delay.

### MapControllerCubit

Holds `GoogleMapController` reference. Provides `animateToPosition()`, `animateToBounds()`, `getVisibleRegion()`. Disposes controller in `close()`.

### Key Files

- `lib/features/discover/logic/discover_bloc.dart`
- `lib/features/discover/logic/discover_event.dart`
- `lib/features/discover/logic/discover_state.dart`
- `lib/features/discover/logic/map_controller_cubit.dart`
- `lib/features/discover/presentation/screens/discover_screen.dart`
- `lib/features/discover/presentation/widgets/search_bar_widget.dart`
- `lib/features/discover/presentation/widgets/map_legend.dart`
- `lib/features/discover/presentation/widgets/create_event_fab.dart`
- `lib/shared/skeleton_layouts/discover_skeleton.dart`
- `assets/map_style_dark.json`

### Dark Map Style

Custom JSON in `assets/map_style_dark.json` — Ink geometry, Ink Surface water/parks, Ink 3 roads, Silver labels, hidden POIs/transit. Loaded via `rootBundle.loadString()`.

## Venue Feature (Session 2.3)

### VenueBloc

`Bloc<VenueEvent, VenueState>` with sealed state variants (initial/loading/loaded/error). Uses `emit.forEach()` on Firestore stream for real-time check-in updates.

**Key files:**
- `lib/features/venue/logic/venue_bloc.dart` — @injectable, injects VenueRepository + CheckInRepository
- `lib/features/venue/logic/venue_state.dart` — Sealed: initial, loading, loaded(venue, activeCheckIns, activeEvents), error
- `lib/features/venue/logic/vibe_picker_cubit.dart` — @injectable, Cubit<VibeType?>, optimistic UI with Firestore persistence
- `lib/features/venue/presentation/sheets/venue_preview_sheet.dart` — DraggableScrollableSheet with static `show()` method
- `lib/features/venue/presentation/screens/venue_detail_screen.dart` — CustomScrollView, SliverAppBar hero, vibe picker, people list

### CheckIn Data Layer (Session 2.4)

- `lib/features/check_in/data/models/check_in_model.dart` — @freezed with extension Firestore converters
- `lib/features/check_in/data/repositories/check_in_repository.dart` — Abstract interface with `checkIn`, `checkOut`, `updateVibe`, `getUserActiveCheckIn`, `getActiveCheckInsStream`, `isWithinProximity`
- `lib/features/check_in/data/repositories/check_in_repository_impl.dart` — @LazySingleton, injects FirebaseService + LocationService
  - **checkIn()**: proximity validation (100m + 10m buffer, 65m GPS accuracy gate), Firestore transaction: soft-delete previous check-in, create new, increment venue count, update user's activeCheckInId
  - **checkOut()**: Firestore transaction: set status='checkedOut', decrement venue count, clear user's activeCheckInId
  - Real-time stream: `getActiveCheckInsStream(venueId)` — Firestore snapshots filtered by status=='active'

### CheckInCubit (Session 2.4)

- `lib/features/check_in/logic/check_in_cubit.dart` — @injectable Cubit<CheckInState>
- **States**: initial, selectingVibe(venue), checkingIn, checkedIn(checkIn), error(message)
- **Flow**: initiateCheckIn(venue) → proximity check → selectVibeAndCheckIn() → repo.checkIn() → checkedIn
- **Background re-validation**: Timer.periodic(15min), auto-checkout after 2 consecutive proximity failures (30min)
- **Widgets**: CheckInButton (contextual: gradient/disabled/jade outline), ProximityIndicator (distance + color)

### Venue Preview → Discover Wiring

Discover screen's BlocListener watches `selectedVenueId` changes → opens `VenuePreviewSheet.show(context, venueId)` as modal bottom sheet.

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
