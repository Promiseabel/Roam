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

## Port Allocation (Multi-Project)

| Project | VM Service Port | DDS Port | Simulator | Emulator UI | Firestore | Auth | Storage | Functions |
|---|---|---|---|---|---|---|---|---|
| **Roam** | 8184 | 8183 | iPhone 16 Pro | 4002 | 8082 | 9098 | 9198 | 5002 |
| **Orbit** | 8182 | 8181 | iPhone 16e | 4000 | 8080 | 9099 | 9199 | 5001 |

## Commands

```bash
flutter pub get                                    # Install dependencies
dart run build_runner build --delete-conflicting-outputs  # Codegen (after model changes)
flutter analyze                                    # Lint -- zero issues required
flutter test                                       # Run tests

# Run in debug mode with MCP inspector (USE THIS for development)
# Always target the iOS Simulator -- never a physical device
flutter run --debug --dart-define=ENABLE_MCP_TOOLS=true --dart-define=PLACES_API_KEY=AIzaSyBDDnOAvyYy4dtgMwqFeb-BTAw8RGgeBU0 --host-vmservice-port=8184 --dds-port=8183 --disable-service-auth-codes -d "iPhone 16 Pro" -v > flutter_logs.txt 2>&1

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
  --host-vmservice-port=8184 --dds-port=8183 --disable-service-auth-codes \
  -d "iPhone 16 Pro" -v > flutter_logs.txt 2>&1
```

| Emulator | Port | URL |
|---|---|---|
| **Emulator UI** | 4002 | http://localhost:4002 |
| **Firestore** | 8082 | localhost:8082 |
| **Auth** | 9098 | localhost:9098 |
| **Storage** | 9198 | localhost:9198 |
| **Functions** | 5002 | localhost:5002 |

**Phone auth in emulator mode**: Any phone number works, any 6-digit OTP code is accepted. No real SMS is sent.

**Data persistence**: Emulator data is wiped on stop by default. Use `--export-on-exit=./firebase-export` and `--import=./firebase-export` to persist data between sessions.

### Live Environment (Cloud Firebase)

Use the real Firebase project (`roam-68cc8`) when testing against production-like data, push notifications, or real phone auth.

```bash
# Run the app against live Firebase (no USE_EMULATORS flag)
flutter run --debug \
  --dart-define=ENABLE_MCP_TOOLS=true \
  --host-vmservice-port=8184 --dds-port=8183 --disable-service-auth-codes \
  -d "iPhone 16 Pro" -v > flutter_logs.txt 2>&1

# Deploy rules/indexes/functions to live Firebase
firebase deploy --only firestore:rules --project roam-68cc8
firebase deploy --only firestore:indexes --project roam-68cc8
firebase deploy --only functions --project roam-68cc8
firebase deploy --only storage --project roam-68cc8
```

**Important**: Always test security rules and Cloud Functions locally with emulators before deploying to live. Never deploy untested rules to production.

### Test Account (Simulator Development Only)

A pre-created email/password account exists for simulator testing, since phone auth requires real SMS on the live Firebase project.

| Field | Value |
|---|---|
| **Email** | `roamtester@test.com` |
| **Password** | `RoamTest123!` |
| **UID** | `0Hw3lKBg8eTI6BRddTNzAWGNPvC3` |
| **Name** | Roam Tester |
| **Vibes** | coffee, music |
| **Auth method** | Email/password |
| **Firebase project** | `roam-68cc8` (live) |

**How to use:**

- **In the app**: A "Debug Sign In" button appears on the phone auth screen when running in `kDebugMode`. Tap it to sign in with these credentials automatically.
- **Via MCP**: The `debug_sign_in` tool signs in with this account programmatically during MCP-driven development.

**Do NOT use this account in production.** It exists solely for local simulator development and automated testing.

### How It Works in Code

`lib/main.dart` checks the `USE_EMULATORS` dart-define flag. When `true` (and in debug mode), `EmulatorService.connectIfEnabled()` redirects all Firebase SDK calls to localhost emulator ports. When `false` or absent, the app connects to the real cloud Firebase project configured in `firebase_options.dart`.

---

## Sense Files (Shared Agent Context)

Detailed reference docs live in `.claude/sense/`. **Agents must read relevant sense files before starting work.**

| File | Content |
|---|---|
| `sense/architecture.md` | Feature-first dir structure, layer rules, Firestore collections, data patterns, Cloud Functions, navigation/routes |
| `sense/conventions.md` | State pattern, model pattern, error handling, BLoC conventions, atomic feature sequence |
| `sense/terminology.md` | Canonical terms (Vibe, Wave, Collab, Check-in), enums, retired terms |
| `sense/brand.md` | Colors (with HEX + tokens), typography, buttons, spacing, motion specs |
| `sense/mcp-workflow.md` | MCP debug tools, Widget ValueKeys, visual iteration loop, interaction examples |
| `sense/api-costs.md` | Google Places API pricing and optimization notes |
| `sense/screenshots/` | MCP Flutter Inspector screenshots for UI iteration |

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

When developing UI, **always run the app with the MCP debug flags** (see Commands above).

**Log monitoring**: After any code change or hot reload, tail `flutter_logs.txt` and check for errors. Fix all errors before moving on -- zero errors required.

**For full MCP tool reference, ValueKeys, and visual iteration workflow, see `sense/mcp-workflow.md`.**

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
