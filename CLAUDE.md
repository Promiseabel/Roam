# Roam -- CLAUDE.md

## What is Roam?

A Flutter real-world social discovery app that helps people connect with others who are physically nearby -- at venues, events, and shared spaces. Users check in to a venue, set their vibe, wave at someone interesting, and if the wave is mutual, propose a **Collab** (a plan to actually meet). Chat unlocks only after both people commit. The app stays out of the way and lets real life take over.

**Tagline:** "for all the people within reach"

## Quick Reference

- **SDK**: Dart >=3.6.0, Flutter >=3.27.0
- **Platforms**: iOS 16+, Android 12+
- **State management**: BLoC / HydratedCubit (flutter_bloc + hydrated_bloc + freezed)
- **DI**: injectable + get_it
- **Routing**: GoRouter (StatefulShellRoute for bottom nav)
- **Backend**: Firebase (Auth, Firestore, Cloud Functions, Storage, Messaging)
- **Networking**: dio + retrofit (Google Places API)
- **Code generation**: build_runner + freezed + json_annotation
- **UI toolkit**: shadcn_ui, flex_color_scheme, skeletonizer, lucide_icons, gap
- **Animation**: flutter_animate, rive
- **Images**: CachedNetworkImage (mandatory for all network images)
- **Maps**: google_maps_flutter, geolocator, Google Places API
- **Logging**: AppLogger (never `print()`)
- **NOT using**: Riverpod, Redux, Provider (for state), equatable (use Freezed sealed classes instead), raw CircularProgressIndicator on main feeds (use Skeletonizer)

## Commands

```bash
flutter pub get                                    # Install dependencies
dart run build_runner build --delete-conflicting-outputs  # Codegen (after model changes)
flutter analyze                                    # Lint -- zero issues required
flutter test                                       # Run tests

# Run in debug mode with MCP inspector (USE THIS for development)
# Always target the iOS Simulator -- never a physical device
flutter run --debug --dart-define=ENABLE_MCP_TOOLS=true --dart-define=PLACES_API_KEY=AIzaSyBDDnOAvyYy4dtgMwqFeb-BTAw8RGgeBU0 --host-vmservice-port=8182 --dds-port=8181 --disable-service-auth-codes -d iPhone -v > flutter_logs.txt 2>&1

flutter run --release                              # Release build
firebase deploy --only firestore:rules             # Deploy security rules
firebase deploy --only firestore:indexes           # Deploy indexes
firebase deploy --only functions                   # Deploy Cloud Functions
cd ios && pod install && cd ..                     # iOS pods (after dep changes)
```

## Firebase Environments

### Local Development (Default)

Use the **Firebase Emulator Suite** for all local development. No cloud costs, no real SMS, instant reads/writes, data resets between runs.

```bash
# Start emulators (run in a separate terminal)
firebase emulators:start --project roam-68cc8

# Run the app connected to local emulators
flutter run --debug \
  --dart-define=ENABLE_MCP_TOOLS=true \
  --dart-define=USE_EMULATORS=true \
  --host-vmservice-port=8182 --dds-port=8181 --disable-service-auth-codes \
  -d iPhone -v > flutter_logs.txt 2>&1
```

| Emulator | Port | URL |
|---|---|---|
| **Emulator UI** | 4000 | http://localhost:4000 |
| **Firestore** | 8080 | localhost:8080 |
| **Auth** | 9099 | localhost:9099 |
| **Storage** | 9199 | localhost:9199 |
| **Functions** | 5001 | localhost:5001 |

**Emulator UI** at `localhost:4000` lets you browse Firestore data, view auth users, inspect storage files, and see function logs — all in the browser.

**Phone auth in emulator mode**: Any phone number works, any 6-digit OTP code is accepted. No real SMS is sent.

**Data persistence**: Emulator data is wiped on stop by default. Use `--export-on-exit=./firebase-export` and `--import=./firebase-export` to persist data between sessions.

### Live Environment (Cloud Firebase)

Use the real Firebase project (`roam-68cc8`) when testing against production-like data, push notifications, or real phone auth.

```bash
# Run the app against live Firebase (no USE_EMULATORS flag)
flutter run --debug \
  --dart-define=ENABLE_MCP_TOOLS=true \
  --host-vmservice-port=8182 --dds-port=8181 --disable-service-auth-codes \
  -d iPhone -v > flutter_logs.txt 2>&1

# Deploy rules/indexes/functions to live Firebase
firebase deploy --only firestore:rules --project roam-68cc8
firebase deploy --only firestore:indexes --project roam-68cc8
firebase deploy --only functions --project roam-68cc8
firebase deploy --only storage --project roam-68cc8
```

**Important**: Always test security rules and Cloud Functions locally with emulators before deploying to live. Never deploy untested rules to production.

### How It Works in Code

`lib/main.dart` checks the `USE_EMULATORS` dart-define flag. When `true` (and in debug mode), `EmulatorService.connectIfEnabled()` redirects all Firebase SDK calls to localhost emulator ports. When `false` or absent, the app connects to the real cloud Firebase project configured in `firebase_options.dart`.

## Architecture

Feature-First BLoC Architecture. **Never mix UI and Logic. Never bypass layer boundaries.**

```
lib/
  main.dart               # Firebase init, DI init, HydratedBloc storage init
  app.dart                # MaterialApp.router, GoRouter, MultiBlocProvider
  injection.dart          # get_it configureDependencies()
  core/
    constants/            # App-wide constants, durations, limits, collection names
    enums/                # VibeType, WaveStatus, CollabStatus, CheckInStatus, EventVisibility
    errors/               # AppException hierarchy, Failure sealed class
    utils/                # AppLogger, validators, formatters, geo utilities
    services/             # AuthService, LocationService, NotificationService, ConnectivityService
    di/                   # injectable configuration, get_it setup
  shared/
    theme/                # FlexColorScheme config, semantic color tokens, typography, brand gradient
    widgets/              # UserAvatar, UserRow, VibeChip, VibePicker, VenuePin, EmptyState, buttons
    extensions/           # BuildContext, DateTime, String extensions
    skeleton_layouts/     # Per-screen Skeletonizer layouts
  features/
    onboarding/           # Phone auth, name+photo, vibe selection, permissions
    discover/             # Map view, venue pins, event pins, search, FAB
    check_in/             # Proximity-gated check-in, single active enforcement
    venue/                # Venue detail, people list, vibe picker, wave buttons
    events/               # Event creation, event detail, venue+event merging
    waves/                # Wave send/receive, waves list, mutual wave screen
    collabs/              # Collab propose/confirm/decline, collabs list
    chat/                 # Chat messages (locked until collab confirmed)
    profile/              # User profile, edit profile, banner picker
    notifications/        # FCM handling, notification settings
    privacy/              # Wave filter settings, blocked users
```

### Feature-First Rules

- Each feature is self-contained with its own `data/`, `logic/`, and `presentation/` layers
- Cross-feature dependencies go through `core/` or `shared/`
- Use `HydratedCubit` for state persistence (user sees cached data on app reopen, then live data streams in)
- All models and states use `Freezed` sealed classes for immutability
- Use semantic color tokens (`theme.colorScheme.primary`) -- never hardcoded hex in code
- Theming via `FlexColorScheme` -- refer to brand colors as semantic tokens

### State Pattern (Mandatory for all features)

```dart
@freezed
sealed class FeatureState with _$FeatureState {
  const factory FeatureState.initial() = _Initial;
  const factory FeatureState.loading() = _Loading;
  const factory FeatureState.loaded({required List<Item> items}) = _Loaded;
  const factory FeatureState.error(String message) = _Error;
}
```

### Atomic Sequence for New Features

When implementing a new feature, follow this order:

```
1. core/             Enums and constants -- if new types needed
2. [feature]/data/   Models (.freezed) + fromFirestore/toFirestore
                     -> Run build_runner after any model change
3. [feature]/data/   Repository interfaces + Firestore implementations
4. [feature]/logic/  HydratedCubit or BLoC + events + states
                     -> Use optimistic UI for toggles/likes/waves
5. [feature]/presentation/  StatelessWidget + BlocBuilder
                     -> Skeletonizer for loading, flutter_animate for loaded
6. shared/           Extract reusable widgets to shared/ if cross-feature
7. Routes            Add to GoRouter if new page
8. firestore.rules   Update if new collections/fields
9. firestore.indexes.json  Update if new composite queries
```

## Terminology

**Use these terms correctly.** These are non-negotiable in all UI copy, code, and documentation.

| Term | Meaning | Usage |
|---|---|---|
| **Roam** | The app itself | App name, branding |
| **Vibe** | User's current mood/intent at a venue | Single-select: Chill, Working, Reading, Listening, Social, Open to meet |
| **Wave** | Low-stakes signal of interest sent to another checked-in user | Ephemeral, 2hr TTL, same-venue only |
| **Mutual Wave** | Both users have waved at each other | Unlocks Collab CTA |
| **Collab** | A mutual plan to meet (Where + When + Note) | States: Pending -> Confirmed -> Active -> Done |
| **Check-in** | Active presence at a venue or event | Proximity-gated, single active at a time |
| **Venue** | A Google Places location (cafe, bar, gym, park) | Pins on Discover map |
| **Event** | User-created gathering at or near a venue | Public or link-only, has duration and radius |
| **Poke** | Lightweight nudge (no notification in V1) | Nice-to-have feature |

**Never use these retired/wrong terms:**

| Wrong | Correct |
|---|---|
| "Reach" (as app name) | "Roam" |
| "Match" | "Mutual Wave" |
| "Date" | "Collab" |
| "Profile browsing" | "Check-in discovery" |
| "Swipe" | "Wave" |

## Navigation

4-tab bottom nav via `StatefulShellRoute.indexedStack`:

| Index | Tab | Screen | Purpose |
|---|---|---|---|
| 0 | Discover | `DiscoverScreen` | Map with venue/event pins, search, FAB |
| 1 | Waves | `WavesListScreen` | Incoming (mutual + received) and Sent waves |
| 2 | Collabs | `CollabsListScreen` | Active, Pending, and Past collabs |
| 3 | Profile | `ProfileScreen` | Photo, banner, name, vibes, settings |

### Routes

```
/auth                           Auth: phone verification
/onboarding                     Onboarding: name, photo, vibes, permissions
/discover                       Tab 1: Map (default/home)
/discover/venue/:venueId        Venue detail (after check-in)
/discover/event/:eventId        Event detail
/waves                          Tab 2: Waves list
/waves/mutual/:waveId           Mutual wave celebration screen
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

## Data Flow

```
Firestore Stream -> Repository -> HydratedCubit/BLoC -> BlocBuilder/BlocListener -> Widget
```

HydratedCubit persists state locally -- the user sees cached data instantly on app reopen, then live data streams in.

### Firestore Collections

| Collection | Purpose | Key Fields |
|---|---|---|
| `users` | User profiles, privacy prefs | uid, firstName, photoUrl, bannerUrl, vibes[], privacyFilter |
| `venues` | Google Places data cache | placeId, name, location, footprint, type |
| `checkIns` | Active check-ins | userId, venueId, eventId?, vibe, checkedInAt, expiresAt |
| `waves` | Wave interactions | fromUserId, toUserId, venueId, status, createdAt, expiresAt |
| `collabs` | Collab plans | userIds[], where, when, note, format, status, confirmedAt, chatId |
| `messages` | Chat messages | collabId, senderId, text, sentAt |
| `events` | User-created events | creatorId, venueId?, name, vibe, radius, visibility, expiresAt |
| `notifications` | Notification log | userId, type, payload, readAt |
| `reports` | User reports for moderation | reporterId, reportedUserId, reason, status |

### Key Business Rules

- **One active check-in** per user at a time. New check-in soft-deletes the previous.
- **Waves expire** after 2 hours with no mutual wave (Cloud Function).
- **Chat locked** until `collab.status === 'confirmed'` or `'active'`.
- **Events auto-expire** at their `expiresAt` timestamp (Cloud Function).
- **Vibe privacy filter**: check sender's current vibe against recipient's `privacyFilter` before showing Wave button.
- **All soft deletes** -- never hard-delete Firestore documents (use `deletedAt`/`deletedBy`).
- **All server timestamps** -- `FieldValue.serverTimestamp()` always, never `DateTime.now()` for writes.
- **No exact location shared** -- venue-level proximity only, no lat/lng exposed to other users.

### Cloud Functions (Firebase, Node.js v2)

| Function | Trigger | Purpose |
|---|---|---|
| `onWaveExpiry` | Scheduled (every 15min) | Soft-delete waves past 2hr TTL |
| `onWaveMutualDetection` | Firestore onCreate (waves) | Detect mutual waves, update both docs, send notifications |
| `onEventExpiry` | Scheduled (every 15min) | Soft-delete expired events, remove map pins |
| `onCheckInExpiry` | Scheduled (every 1hr) | Safety-net expiry for stale check-ins (24hr) |
| `onNotificationDispatch` | Firestore onCreate (notifications) | Send FCM push notification |
| `onMessageSync` | Firestore onCreate (messages) | Update collab lastMessage, trigger notification |
| `onCollabReminder` | Scheduled (every 5min) | Send 30-min-before reminders for confirmed collabs |
| `onProfileDenormalization` | Firestore onUpdate (users) | Sync denormalized user data across collections |
| `onAccountDeletion` | HTTP callable | GDPR-compliant account and data deletion |
| `onUserBlocked` | Firestore onCreate (blockedUsers) | Clean up waves/collabs between blocked users |

---

## Brand & Design

### Colors

| Name | HEX | Usage |
|---|---|---|
| **Tangerine** | `#FF5C35` | Primary brand, CTAs, icons, interactive elements |
| **Hot Pink** | `#FF3D8A` | Events accent, emphasis, alerts |
| **Jade** | `#00C896` | Collabs accent, success, active states |
| **Ink** | `#0B0C14` | Primary dark background |
| **Ink Surface** | `#12141F` | Cards, elevated surfaces |
| **Ink 3** | `#1C1E2E` | Secondary surface, modal backgrounds |
| **Silver** | `#A3A8C3` | Secondary text, labels, metadata |
| **Cloud White** | `#F4F5FF` | Primary text on dark backgrounds |
| **Warm Cream** | `#FAF7F2` | Light theme scaffold background |
| **Brand Gradient** | `linear-gradient(135deg, #FF5C35 0%, #FF3D8A 60%, #00C896 100%)` | Logo, CTAs, hero text |

> **Source of truth:** BRD (`Context/Roam_BRD_v1.docx`). In code, use `ColorTokens.tangerine`, `.hotPink`, `.jade`, etc.

### Typography

| Typeface | Weight | Usage |
|---|---|---|
| **Syne** | ExtraBold 800, Bold 700, SemiBold 600 | Display headings, logo, section titles |
| **DM Sans** | Regular 400, Medium 500, SemiBold 600 | Body text, UI labels, buttons |
| **Space Mono** | Regular 400, Bold 700 | Code, metadata labels, tags, timestamps |

### Buttons

- **Shape**: pill (border-radius: 100px)
- **Primary**: brand gradient background, white text
- **Outline**: transparent BG, 1.5px Tangerine border, Tangerine text
- **Ghost**: `rgba(255,255,255,0.07)` BG, Cloud White text
- **Danger**: `rgba(255,61,138,0.15)` BG, 1.5px Hot Pink border, Hot Pink text

### Spacing

Base unit: **4px**. All spacing must be multiples of 4.
Scale: 4 / 8 / 12 / 16 / 24 / 32 / 48 / 64 / 80px

### Motion

| Type | Spec |
|---|---|
| **Entrance** | Fade in + 8px upward translate, 300ms ease-out cubic |
| **Page transitions** | Horizontal slide, spring physics (stiffness 280, damping 24) |
| **Button press** | Scale to 0.96 |
| **Success** | Jade glow pulse |
| **Error** | Hot Pink + shake (3 cycles, 6px) |

---

## Agent Team Workflow

**All prompts run as agent teams.** Claude Code orchestrates 4 specialized agents:

| Agent | File | Role |
|---|---|---|
| **orbit-backend** | `.claude/agents/architect-developer.md` | Architecture, data modeling, BLoC, Firebase, implementation |
| **orbit-auditor** | `.claude/agents/quality-assurant.md` | Code review, security audit, testing, QA |
| **mobile-designer** | `.claude/agents/mobile-designer.md` | UI/UX design, screenshots, visual iteration |
| **docs-specialist** | `.claude/agents/documentation-specialist.md` | Documentation, changelogs, guides |

### How to run tasks

1. **Spawn a team** for any non-trivial task
2. **Assign agents by role** -- backend work -> orbit-backend, UI work -> mobile-designer, etc.
3. **Run agents in parallel** when their work is independent
4. **Always include orbit-auditor** for review after implementation

### Shared Sense Folder

Agents read and write to `.claude/sense/` for shared context:

| File | Purpose |
|---|---|
| `terminology.md` | Canonical term definitions (Roam, Wave, Collab, Vibe, Check-in) |
| `screenshots/` | MCP Flutter Inspector screenshots for UI iteration |
| `architecture.md` | Detailed architecture, Firebase collections, data patterns |
| `conventions.md` | Code style, error handling, model patterns, BLoC conventions |

**Agents must check sense/ before starting work** to stay aligned. Write findings back to sense/ for other agents.

---

## Documentation

All project documentation lives in `Documentation/`:

| File | Purpose |
|---|---|
| `PRD.md` | Product Requirements Document -- features, user stories, acceptance criteria |
| `SDD.md` | System Design Document -- architecture, data model, security rules, Cloud Functions |
| `TSD.md` | Technical Specification Document -- screen specs, components, animations, CI/CD |
| `AUDIT_REPORT.md` | Quality audit -- issues found, fixes applied, warnings |
| `IMPLEMENTATION_SESSIONS.md` | Session-by-session build plan with copy-pasteable prompts |

**Before implementing any feature, read the relevant sections from PRD, SDD, and TSD.**

---

## Development Workflow (MCP Flutter Inspector)

When developing UI, **always run the app with the MCP debug flags**:

```bash
flutter run --debug --dart-define=ENABLE_MCP_TOOLS=true --dart-define=PLACES_API_KEY=AIzaSyBDDnOAvyYy4dtgMwqFeb-BTAw8RGgeBU0 --host-vmservice-port=8182 --dds-port=8181 --disable-service-auth-codes -d iPhone -v > flutter_logs.txt 2>&1
```

**Log monitoring**: After any code change or hot reload, tail `flutter_logs.txt` and check for errors. Fix all errors before moving on -- zero errors required.

### MCP Debug Tools Available

The app registers custom MCP tools in debug mode (see `main.dart`):

| Tool | What it does |
|---|---|
| `navigate_to_route` | Navigate to any GoRouter path (e.g. `/discover`, `/waves`, `/profile`) |
| `list_routes` | List all available routes in the app |
| `tap_widget` | Tap a widget by its `ValueKey` string |
| `double_tap_widget` | Double tap a widget by `ValueKey` (two taps < 300ms) |
| `long_press_widget` | Long press a widget by its `ValueKey` string |
| `tap_coordinates` | Tap at raw (x, y) screen coords -- no ValueKey needed |
| `enter_text` | Type text into focused input (triggers `onChanged`) |
| `ime_action` | Send keyboard action: done, next, search, go, send |
| `scroll_widget` | Scroll/drag at a widget (by key) or screen center |
| `swipe_widget` | Swipe with fling velocity (left/right/up/down) |
| `drag_drop` | Drag from one widget to another (or to x/y coords) |
| `pinch_zoom` | Two-finger pinch zoom (scale 0.5-3.0) |
| `wait_for_widget` | Check if a widget with a given `ValueKey` is present |
| `get_screenshots` | Take a screenshot of the current screen (built-in) |
| `hot_reload_flutter` | Hot reload after code changes (built-in) |
| `get_app_errors` | Get recent runtime errors (built-in) |

### Widget ValueKeys for Automation

Key interactive widgets have `ValueKey` identifiers for use with `tap_widget` / `enter_text`:

| Key | Widget | Screen |
|---|---|---|
| `phone_input` | Phone number text field | Onboarding: Phone Auth |
| `otp_input` | OTP code input | Onboarding: OTP Verify |
| `name_input` | First name text field | Onboarding: Name+Photo |
| `photo_picker` | Profile photo picker | Onboarding: Name+Photo |
| `vibe_grid` | Vibe selection grid | Onboarding: Vibe Selection |
| `onboarding_continue` | Continue/Next button | Onboarding (all steps) |
| `search_bar` | Venue/event search field | Discover |
| `map_view` | Google Map widget | Discover |
| `create_event_fab` | FAB (calendar icon) | Discover |
| `check_in_button` | Check In Here CTA | Venue Preview Sheet |
| `vibe_picker` | Vibe selection chips | Venue Detail |
| `wave_button` | Wave button on user row | Venue Detail |
| `propose_collab_cta` | Propose a Collab CTA | Mutual Wave |
| `collab_where_input` | Where field | Collab Propose |
| `collab_when_date` | Date picker | Collab Propose |
| `collab_when_time` | Time picker | Collab Propose |
| `collab_note_input` | Note text field | Collab Propose |
| `send_collab` | Send Collab button | Collab Propose |
| `confirm_collab` | Confirm button | Collab Incoming |
| `chat_input` | Message text field | Chat |
| `chat_send` | Send message button | Chat |
| `edit_profile_button` | Edit Profile button | Profile |
| `bottom_nav` | Bottom navigation bar | All main screens |

### Interaction Workflow

Chain interaction tools with screenshots for end-to-end verification:
```
1. navigate_to_route -> go to /discover
2. get_screenshots -> see map with venue pins
3. tap_coordinates (on a venue pin) -> open venue preview sheet
4. tap_widget (key: "check_in_button") -> check in
5. tap_widget (key: "vibe_picker") -> select a vibe
6. tap_widget (key: "wave_button") -> wave at someone
7. get_screenshots -> verify wave sent state
```

### Visual Iteration Loop -- THIS IS YOUR EYES

Screenshots are how you **see** the actual app. Never ship UI changes without visual verification.

**Full iteration workflow:**
1. `list_routes` -- discover available screens
2. `navigate_to_route` -- go to the target screen
3. `get_screenshots` -- see the current state (save to `.claude/sense/screenshots/`)
4. Make code changes
5. `hot_reload_flutter` -- apply changes
6. `get_screenshots` -- verify the result
7. Compare before/after -- iterate until the UI matches brand guidelines
8. Repeat for every screen

**Screenshot every screen you change.** Navigate to it, screenshot before, make changes, hot reload, screenshot after. This is non-negotiable for UI work.

**Key routes for full-app review:**
```
/auth                -- Phone verification
/onboarding          -- Onboarding flow
/discover            -- Discover map (home/default)
/waves               -- Waves list
/collabs             -- Collabs list
/profile             -- Profile with settings
/profile/edit        -- Edit profile
/profile/privacy     -- Privacy settings
```

---

## Critical Rules

### Code & Architecture

1. **Before writing any code**: read the relevant PRD/SDD/TSD sections. Verify no security, data integrity, performance, or edge-case issues.
2. **After modifying models**: run `dart run build_runner build --delete-conflicting-outputs`
3. **After any code change**: run `flutter analyze` -- fix ALL issues before done
4. **Never import Firebase in feature logic layer** -- logic must stay pure Dart where possible
5. **Never hard-delete Firestore documents** -- soft deletes only (`deletedAt`/`deletedBy`)
6. **Always use `FieldValue.serverTimestamp()`** -- never `DateTime.now()` for Firestore writes
7. **Batch writes max 499 operations** (Firestore limit)
8. **One active check-in at a time** -- enforce in repository and security rules
9. **Chat access gated on Collab status** -- only `confirmed` or `active` collabs unlock chat
10. **No exact location shared** -- venue-level proximity only, no lat/lng exposed between users
11. **BLoC / HydratedCubit only** -- no Riverpod, no raw setState for app state
12. **Freezed sealed classes** for all models and states -- no equatable, no manual == overrides
13. **Git commit each session**: at the end of each session (or after completing a major milestone), stage changed files with `git add` and create a descriptive commit. Don't commit after every small edit -- commit once per session or major update.

### UI Standards (The "Shadcn-Meta" Standard)

14. **Loading states are MANDATORY** -- every screen must have a Loading state using `Skeletonizer`. Never use raw `CircularProgressIndicator` on a main feed.
15. **All network images** must use `CachedNetworkImage` with a `placeholder` and `errorWidget`
16. **Use `Gap` package** instead of `SizedBox` for spacing -- keeps widget tree clean
17. **Empty states** -- if a list is empty, show a dedicated illustration (using Lucide icons + message), never a blank screen
18. **Haptic feedback** -- add `HapticFeedback.lightImpact()` to primary buttons (Wave, Send Collab, Confirm, Check In)
19. **Animation** -- apply `flutter_animate` to Loaded states (e.g., `.animate().fadeIn().slideY()`)
20. **Error boundaries** -- wrap every main feature screen in a `BlocConsumer` that listens for `.error` state and shows a SnackBar or BottomModal
21. **StatelessWidget by default** -- use `StatelessWidget` and consume Cubits via `BlocBuilder`
22. **Touch targets** -- minimum 48dp on all interactive elements
23. **Spacing** -- use 4px grid, `Gap(n)` for all margins and padding

### Privacy & Security

24. **No background location tracking** -- location used only for proximity check-in gating
25. **Users visible only when checked in** -- checking out removes from all venue people lists immediately
26. **First name only** -- no last name, no handle, no social links visible to other users
27. **Phone number never exposed** to other users
28. **Wave button disabled** when sender's vibe doesn't match recipient's privacy filter
29. **Rate limiting** on waves, check-ins, and collab proposals

### Performance Targets

| Metric | Target |
|---|---|
| Map pin load | < 1.5s |
| Wave delivery | < 500ms |
| Check-in propagation | < 3s |
| Chat message delivery | < 1s |
| App cold start | < 2s |
| Scroll | 60 FPS |
| Memory | < 150MB baseline |
| App size | < 50MB initial download |
