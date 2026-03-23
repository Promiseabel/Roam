# Roam V1 Audit Report

**Date:** 2026-03-23
**Auditor:** Claude Code (orbit-auditor agent team)
**Codebase Version:** Post-Session 8.1 (commit d6dfa67)

---

## Summary

**Overall Health: YELLOW** -- The codebase is architecturally sound and production-ready in most areas, but has critical gaps in test coverage and a few architectural boundary violations that should be fixed before launch.

| Area | Rating | Notes |
|---|---|---|
| Static Analysis | Green | 0 errors, 0 warnings, 11 info-level |
| Architecture | Yellow | 2 boundary violations (core → features, shared → features) |
| Security Rules | Green | All 9 collections + subcollection covered, comprehensive |
| UI Standards | Green | Shadcn-Meta checklist fully met |
| Data Models | Green | All models use Freezed, field alignment verified |
| Performance | Yellow | Some unbounded queries, no map clustering |
| Test Coverage | Red | 0% -- only 1 default test file, 0 unit tests |

---

## Critical Issues

### C1. Zero Test Coverage
**Severity:** Critical
**Files:** `test/widget_test.dart` (only file)

The project has 251 Dart files, ~47K LOC, 17+ BLoCs/Cubits, 9 repositories, and exactly 0 meaningful tests. The single `widget_test.dart` is the default Flutter scaffold test.

**Untested BLoCs/Cubits (17):**
- `AuthCubit` (auth flow -- highest priority)
- `OnboardingCubit` (onboarding flow)
- `DiscoverBloc` (map/venue discovery)
- `VenueBloc` (venue detail)
- `WavesBloc` (wave list)
- `WaveActionCubit` (send/dismiss waves)
- `WaveBadgeCubit` (unread wave count)
- `CheckInCubit` (check-in/out)
- `CollabsListCubit` (collab list)
- `CollabDetailCubit` (collab detail)
- `CollabProposeCubit` (propose collab)
- `CollabBadgeCubit` (unread collab count)
- `CallCubit` (voice/video call)
- `ChatCubit` (messaging)
- `ProfileCubit` / `EditProfileCubit` (profile)
- `BlockedUsersCubit` / `PrivacyCubit` (privacy)
- `EventCreateCubit` (events)
- `NotificationSettingsCubit` (notification prefs)
- `MapControllerCubit` / `VibePickerCubit` (UI state)

**Untested Repositories (9):**
- `AuthRepositoryImpl`
- `VenueRepositoryImpl`
- `WaveRepositoryImpl`
- `CheckInRepositoryImpl`
- `CollabRepositoryImpl`
- `ChatRepositoryImpl`
- `ProfileRepositoryImpl`
- `BlockRepositoryImpl`
- `EventRepositoryImpl`

**Fix:** Session 8.3 is planned for this. Prioritize AuthCubit, DiscoverBloc, WavesBloc, CollabsListCubit, and ChatCubit.

### C2. Core imports from Features (Architecture Violation)
**Severity:** Critical
**File:** `lib/core/services/notification_service.dart:3-4`

```dart
import 'package:roam/features/notifications/logic/notification_settings_cubit.dart';
import 'package:roam/features/notifications/logic/notification_settings_state.dart';
```

Core layer must not depend on feature layer. This creates a circular dependency risk and violates the architecture boundary.

**Fix:** Extract the notification settings interface into `core/` or inject the settings dependency via constructor parameter instead of direct import.

### C3. Shared imports from Features (Architecture Violation)
**Severity:** Critical
**File:** `lib/shared/widgets/app_shell.dart:3-4`

```dart
import 'package:roam/features/collabs/logic/collab_badge_cubit.dart';
import 'package:roam/features/waves/logic/wave_badge_cubit.dart';
```

Shared layer must not depend on feature layer.

**Fix:** Move badge cubits to `core/` or `shared/`, or inject via BlocProvider from above in the widget tree.

---

## Warnings

### W1. setState Usage (10 instances)
**Files:**
- `lib/features/discover/presentation/screens/discover_screen.dart:195` -- map style loading
- `lib/features/discover/presentation/widgets/search_bar_widget.dart:100,211` -- search clear button
- `lib/features/privacy/presentation/widgets/block_report_sheet.dart:83,120,178,211,261` -- submit loading state
- `lib/features/chat/presentation/widgets/chat_input.dart:49,123` -- text input state

**Assessment:** These are all in presentation widgets for local UI state (text field content, loading spinners, modal state). This is acceptable Flutter practice -- BLoC is overkill for local widget state like "is the text field empty". **No action needed** -- these are not app state violations.

### W2. Unbounded Firestore Queries
**Files:**
- `lib/features/waves/data/repositories/wave_repository_impl.dart` -- several `.snapshots()` and `.get()` calls
- `lib/features/check_in/data/repositories/check_in_repository_impl.dart` -- `.snapshots()` and `.get()` calls
- `lib/features/chat/data/repositories/chat_repository_impl.dart:29,95` -- message streams

**Assessment:** Most queries are already scoped by `where` clauses (userId, venueId, collabId) which naturally limit results. However, message streams should have a `.limit()` to prevent loading entire chat history at once.

**Fix:** Add `.limit(50)` to message list queries with pagination support.

### W3. No Map Pin Clustering
**File:** `lib/features/discover/presentation/screens/discover_screen.dart`

The discover map does not implement marker clustering. With many venues in a dense area, pins will overlap.

**Fix:** Add `flutter_map_marker_cluster` or implement manual clustering logic. This can be deferred to a post-launch improvement.

### W4. Info-Level Analyzer Issues (11)
**Files:** `lib/main.dart` (7), `lib/core/services/notification_service.dart` (4)

All are in MCP debug tool code (`main.dart`) or DI-registered services (`notification_service.dart`). No functional impact.

---

## Suggestions

### S1. Missing `firestore.indexes.json` Composite Indexes
**File:** `firebase/firestore.indexes.json`

Verify all compound queries have corresponding indexes. Key queries that may need composite indexes:
- Waves by `toUserId` + `status` + `expiresAt`
- CheckIns by `venueId` + `status` + `expiresAt`
- Messages by `collabId` + `sentAt`
- Events by `venueId` + `status` + `expiresAt`

**Action:** Test all queries in emulator and note any index creation prompts from Firestore.

### S2. Move Badge Cubits to Shared Layer
Move `WaveBadgeCubit` and `CollabBadgeCubit` to `shared/logic/` since they're consumed by `AppShell` in the shared layer. This fixes W3 and keeps the dependency graph clean.

### S3. Extract Notification Settings Interface
Create an abstract `NotificationSettingsProvider` in `core/` that `NotificationService` depends on, then implement it in the notifications feature.

### S4. Add Integration Tests for Critical Flows
Priority order:
1. Auth flow (phone verify → OTP → sign in → redirect)
2. Wave send flow (check-in → discover → wave → mutual)
3. Collab creation (mutual wave → plan → confirm)
4. Chat messaging (collab confirmed → send message → receive)
5. Check-in/out flow

---

## Passed Checks

### Static Analysis
- 0 errors, 0 warnings
- 0 `print()` calls (all logging uses AppLogger)
- 0 Riverpod imports
- 0 Equatable imports
- 0 cross-feature imports between features

### Architecture Compliance
- All 11 features follow `data/` + `logic/` + `presentation/` structure
- All 9 repositories have abstract interfaces + `@LazySingleton` implementations
- All 18 states use `@freezed` sealed classes
- All 3 events use `@freezed` sealed classes
- All BLoCs/Cubits properly annotated (`@injectable` or `@lazySingleton`)
- AuthCubit and OnboardingCubit correctly use `@lazySingleton` (shared state)

### Security Rules
- All 9 collections covered: users, venues, checkIns, waves, collabs, messages, events, notifications, reports
- `blockedUsers` subcollection under users: covered
- `allow delete: if false` on all main collections (soft delete enforced)
- Wave self-send prevention: `fromUserId != toUserId` on create
- Collab participant validation: `isParticipant()` helper
- Message access gated on collab `confirmed`/`active` status
- User can only create/update own data (isOwner checks)
- Immutable fields protected (uid, createdAt, userId, venueId)
- Reports: write-only (no client reads), self-report prevention
- Notifications: only Cloud Functions create, users can only mark own as read
- No `allow write: if true` or `allow read: if true` anywhere

### UI Standards (Shadcn-Meta)
- Skeletonizer on all 6 main list screens
- Empty states with Lucide icons on all list screens
- BlocConsumer error handling with ErrorSnackbar.show() on every screen
- flutter_animate fadeIn/slideY on all loaded content
- HapticFeedback on all primary action buttons
- Gap() used universally for spacing (0 SizedBox spacing violations)
- ColorTokens used consistently (no inappropriate hardcoded colors)
- CachedNetworkImage for all network images (0 Image.network)
- Touch targets >= 48dp on all interactive elements
- Semantics labels on interactive elements
- Typography: Syne (headlines), DMSans (body), SpaceMono (labels)

### Data Models
- All models use `@freezed` + `@JsonSerializable`
- Proper `fromJson`/`toJson` factories
- Timestamp handling via `@TimestampConverter`
- Null safety properly applied

---

## Metrics

| Metric | Value |
|---|---|
| **Dart files** | 251 |
| **Lines of code** | ~47,000 |
| **Features** | 11 |
| **BLoCs/Cubits** | 21 |
| **Repositories** | 9 (abstract + impl) |
| **Freezed states** | 18 |
| **Freezed events** | 3 |
| **Screens** | ~24 |
| **Shared widgets** | ~15 |
| **GoRouter routes** | 24 |
| **Firestore collections** | 9 + 1 subcollection |
| **Security rules** | Comprehensive (307 lines) |
| **Cloud Functions** | 6 (onWaveCreated, onCollabUpdated, onMessageCreated, onAccountDeletion, onProfileSync, onVenueRefresh) |
| **Test files** | 1 (default only) |
| **Test coverage** | 0% |
| **flutter analyze errors** | 0 |
| **flutter analyze warnings** | 0 |
| **flutter analyze info** | 11 |

---

## Detailed Findings

### 1. Static Analysis

`flutter analyze` output: **11 info-level issues, 0 errors, 0 warnings.**

| # | File | Rule | Description |
|---|---|---|---|
| 1-4 | `notification_service.dart` | `unreachable_from_main` | Service registered via DI, not directly referenced from main |
| 5 | `main.dart:116` | `discarded_futures` | MCP tool handler fire-and-forget |
| 6 | `main.dart:147` | `cascade_invocations` | Cascade style suggestion |
| 7 | `main.dart:253` | `cascade_invocations` | Cascade style suggestion |
| 8-9 | `main.dart:255,259` | `require_trailing_commas` | Missing trailing commas |
| 10 | `main.dart:456` | `cascade_invocations` | Cascade style suggestion |
| 11 | `main.dart:460` | `discarded_futures` | MCP tool handler fire-and-forget |

**Prohibited patterns:** 0 `print()`, 0 Riverpod imports, 0 Equatable imports.

**setState usage:** 10 instances, all in presentation layer for local widget state (acceptable).

### 2. Architecture Compliance

**Feature structure:** All 11 features have correct `data/` + `logic/` + `presentation/` dirs.

**Cross-feature imports:** 0 violations between features.

**Boundary violations (2):**
1. `core/services/notification_service.dart` → `features/notifications/logic/`
2. `shared/widgets/app_shell.dart` → `features/collabs/logic/` and `features/waves/logic/`

**DI annotations:** All correct. Repositories use `@LazySingleton(as: Interface)`, Cubits use `@injectable` or `@lazySingleton` as appropriate.

**Freezed coverage:** All 18 states and 3 events use `@freezed`.

### 3. Security Rules

**Coverage:** 9/9 collections + 1/1 subcollection = 100%

**Rule-by-rule analysis:**

| Collection | Read | Create | Update | Delete | Notes |
|---|---|---|---|---|---|
| users | authenticated | owner + validated | owner + immutable fields | false | Soft delete only |
| blockedUsers | owner | owner | false | owner | Subcollection |
| venues | authenticated | authenticated + validated | authenticated + identity frozen | false | |
| checkIns | authenticated | owner + active status | owner + identity frozen | false | |
| waves | participant only | sender + self-prevention | participant + identity frozen | false | |
| collabs | participant | proposer + 2 participants | participant + identity frozen | false | |
| messages | participant + collab status | sender + collab status | sender/participant + text frozen | false | Gated on confirmed/active |
| events | authenticated | creator + validated | creator or attendee join | false | |
| notifications | owner | false (server only) | owner + readAt only | false | |
| reports | false | reporter + self-prevention | false | false | Write-only |

**No security gaps found.**

### 4. UI Standards

All screens pass the Shadcn-Meta checklist. See "Passed Checks" section above.

**Remaining CPI instances (5):** All in buttons (brand_gradient_button, check_in_button, block_report_sheet, loading_overlay, phone_auth_screen). These are inline loading indicators, not main-feed loaders. Acceptable.

### 5. Data Model Compliance

All models use Freezed with proper JSON serialization. Field names follow Firestore conventions (camelCase). Timestamp handling uses custom converters.

### 6. Performance

**Unbounded queries:** Message streams should add `.limit(50)` for pagination.

**Map clustering:** Not implemented. Could cause UI issues with dense venue areas.

**Const constructors:** Properly used throughout. No expensive build method operations found.

**Streams vs reads:** Most patterns are appropriate. Badge cubits correctly use streams for real-time counts.

### 7. Test Coverage

**Current state:** 0% coverage. 1 default test file, 0 meaningful tests.

**Priority test targets:**
1. AuthCubit (auth flows, state transitions)
2. WavesBloc (send, dismiss, mutual detection)
3. CollabsListCubit (propose, confirm, decline)
4. ChatCubit (send message, stream updates)
5. CheckInCubit (check-in, check-out, expiry)
6. OnboardingCubit (validation, completeOnboarding)

**Session 8.3 is planned to address this.**
