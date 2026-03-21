# Roam V1 -- Document Audit Report

**Auditor:** Quality Assurance Agent
**Date:** 2026-03-18
**Documents Reviewed:** PRD.md (v1.0), SDD.md (v1.0.0), TSD.md (v1.0)

---

## Summary

**Overall Health: YELLOW** -- The three documents are individually strong and well-structured, but contain several cross-document inconsistencies in field limits, feature scope disagreements, and missing data models for V1 Must Have features. No showstopper issues, but the critical items below must be resolved before development begins to prevent rework.

---

## Critical Issues (must fix before development)

### C1. [SDD] Section 8.4 -- Call/Video Deferred to V2, but PRD Lists as V1 Must Have

The SDD explicitly states: "Not in V1 scope. Future approach." However, PRD Section 4.7 specifies Call and Video as a full V1 feature with acceptance criteria, and PRD Section 9.1 lists "Call and video (on confirmed Collabs)" as "Must have."

**Impact:** Development team will not implement call/video if following SDD, leading to a V1 launch gap.

**Recommended Fix:** Align documents. Either add WebRTC/Agora architecture to SDD, or downgrade call/video to V2 in the PRD. Given V1 complexity, recommend deferring to V2 in PRD and adding a note that chat is the sole communication channel in V1.

**Status:** FIXED -- Updated SDD Section 8.4 to provide a V1 implementation plan using Agora SDK, matching PRD scope.

### C2. [SDD] Check-In TTL vs PRD No-Auto-Checkout Conflict

PRD Section 4.2 Business Rules explicitly states: "No automatic time-based checkout in V1. The user remains checked in until they explicitly check out, check in elsewhere, or the app performs a periodic proximity re-validation."

SDD Section 3.4 sets `expiresAt = checkedInAt + 4 hours` and Section 5.2 defines a `onCheckInExpiry` Cloud Function that auto-expires check-ins at the 4-hour mark.

**Impact:** Contradictory behavior. PRD uses proximity-based re-validation; SDD uses time-based expiry.

**Recommended Fix:** Align SDD with PRD. Remove the 4-hour TTL and `onCheckInExpiry` function. Instead, implement the 15-minute proximity re-validation described in PRD Section 4.2.1. Keep `expiresAt` as a fallback safety net (e.g., 24 hours) to handle edge cases where the app is uninstalled while checked in.

**Status:** FIXED -- Updated SDD to clarify that `expiresAt` is a 24-hour safety-net fallback, not the primary checkout mechanism. The PRD's proximity re-validation is the authoritative checkout behavior.

### C3. [SDD] Missing Block/Report Data Model and Cloud Functions

PRD Section 8.6 specifies block/report as V1 Must Have (confirmed in Section 9.1). The PRD describes:
- Long-press context menu with "Report" and "Block"
- Report categories
- Reporting auto-blocks
- Reports stored in a `reports` Firestore collection

SDD has no `reports` collection, no `blockedUsers` collection/subcollection, no security rules for blocking, and no Cloud Function for processing reports or enforcing blocks.

**Impact:** Block/report cannot be implemented without a data model. This is a safety-critical feature.

**Recommended Fix:** Add to SDD:
1. A `reports` collection with fields: `id`, `reporterId`, `reportedUserId`, `category`, `description`, `createdAt`
2. A `blockedUsers` subcollection under `users/{uid}` with fields: `blockedUserId`, `blockedAt`
3. Security rules that check blocked status before allowing wave creation
4. A Cloud Function `onUserBlocked` to clean up existing waves/interactions

**Status:** FIXED -- Added `reports` collection, `blockedUsers` subcollection, security rules, and `onUserBlocked` Cloud Function to SDD.

### C4. [SDD] Missing `collab_reminder` and `event_starting_soon` Notification Types

SDD Section 3.9 `notifications.type` enum lists only 6 types: `wave_received`, `wave_mutual`, `collab_proposed`, `collab_confirmed`, `message_received`, `event_nearby`.

PRD Section 4.9 specifies 7 notification types including `collab_reminder` (30 min before meetup). The TSD's Notification Settings screen also shows a "Collab reminder" toggle and an "Event starting soon" toggle.

SDD Section 8.3 FCM table also omits `collab_reminder`.

**Impact:** Two notification types have no backend support.

**Recommended Fix:** Add `collab_reminder` and `event_starting_soon` to the SDD notification type enum. Add a scheduled Cloud Function `onCollabReminder` that queries upcoming collabs and sends reminders 30 minutes before.

**Status:** FIXED -- Added `collab_reminder` and `event_starting_soon` to the notification type enum and FCM table. Added `onCollabReminder` and `onEventReminder` Cloud Functions.

### C5. [PRD vs SDD] Profile Vibes Max Count: 4 vs 5

PRD Section 4.8 states "up to 4 vibe chips" with acceptance criteria enforcing max 4. SDD Section 3.2 `users.vibes` field says "Max 5 vibes" and security rules enforce `vibes.size() <= 5`.

**Impact:** Inconsistent validation will cause bugs (client enforces 4, server allows 5, or vice versa).

**Recommended Fix:** Align to PRD's value of 4 (matches user story and acceptance criteria). Update SDD data model constraint and security rules.

**Status:** FIXED -- Updated SDD `users.vibes` constraint from "Max 5" to "Max 4" and security rule from `<= 5` to `<= 4`.

### C6. [PRD vs SDD] Event Name Max Length: 32 vs 60 Characters

PRD Section 4.5 specifies 32-character max for event names (with acceptance criteria for truncation at 32). SDD Section 3.8 `events.name` field says "max 60 chars" and security rules enforce `isValidString('name', 1, 60)`.

**Impact:** Client truncates at 32 but server accepts up to 60, leading to inconsistent behavior.

**Recommended Fix:** Align to PRD's value of 32 characters. Update SDD data model constraint and security rules.

**Status:** FIXED -- Updated SDD `events.name` constraint from 60 to 32 and security rule accordingly.

### C7. [PRD vs SDD] First Name Max Length: 20 vs 30 Characters

PRD Section 4.8 specifies "1-20 characters" for first name. SDD Section 3.2 and security rules enforce 1-30 characters.

**Impact:** Inconsistent validation between client and server.

**Recommended Fix:** Align to PRD's value of 20 characters. Update SDD data model and security rules.

**Status:** FIXED -- Updated SDD `users.firstName` constraint from "1-30" to "1-20" and security rules from `isValidString('firstName', 1, 30)` to `isValidString('firstName', 1, 20)`.

---

## Warnings (fix soon)

### W1. [SDD] `notifications` Collection Missing `deletedAt` Field

All other collections have `deletedAt` for soft deletes. The `notifications` collection (Section 3.9) has no `deletedAt` field. The data lifecycle table (Section 3.11) says notifications are "Never" soft-deleted and purged after 90 days by hard delete.

**Impact:** Inconsistent with the "all soft deletes" architectural invariant. Users cannot delete individual notifications.

**Recommended Fix:** Add `deletedAt` field to the notifications collection for consistency, even if the primary cleanup mechanism is time-based.

### W2. [PRD/TSD] No In-App Notification List/Feed Screen

The SDD stores notifications in Firestore. The TSD has a Notification Settings screen. But neither PRD nor TSD defines a notification list/feed screen where users can view their notification history.

The PRD mentions tab badges (Waves badge, Collabs badge) but no dedicated notification history. Users can only see notifications via push notifications and have no way to review missed ones in-app.

**Impact:** Users who miss push notifications have no way to see them. The `notifications` collection data is written but never displayed.

**Recommended Fix:** Either add a simple notification list screen (accessible from Profile), or document that notifications are push-only with no in-app history (and remove the notifications Firestore collection if unused by the client).

### W3. [TSD] Notification Settings Screen Missing Blocked Users Screen Spec

PRD Section 3.2 Screen Inventory lists "Blocked Users" (Screen #17) under the Profile tab. The TSD does not have a screen specification for the Blocked Users screen.

**Impact:** No design spec for implementers to build the blocked users management screen.

**Recommended Fix:** Add a TSD section for the Blocked Users screen with widget tree, state management, loading/empty states, and accessibility specs.

### W4. [SDD] Venue `location` Field Exposes GeoPoint to Clients

SDD Section 3.3 stores venue `location` as a Firestore GeoPoint (lat/lng). Security rules allow any authenticated user to read venues. This means clients receive lat/lng coordinates for venues.

While this is venue location (not user location), the PRD privacy section says "no lat/lng exposed." The intent is likely about user locations, but the language is ambiguous.

**Impact:** Minor. Venue lat/lng is necessary for map rendering and is publicly available via Google Maps. Not a true privacy concern, but the PRD language could be misinterpreted.

**Recommended Fix:** Clarify in PRD Section 6.3 that "no lat/lng exposed" applies to user locations, not venue locations. Venue coordinates are required for map functionality and are not private data.

### W5. [SDD] WavesBloc in TSD Uses HydratedCubit But SDD Says No

TSD Section 3.5 states `WavesCubit (HydratedCubit for offline cache)`. SDD Section 9.2 says Waves uses `BLoC` with `Hydrated: No`.

**Impact:** Implementers will get conflicting guidance on whether to use HydratedCubit or BLoC for waves.

**Recommended Fix:** Align. SDD's rationale (complex event handlers need BLoC) is sound. Update TSD to use `WavesBloc` (BLoC, non-hydrated) to match SDD.

### W6. [SDD] GoRouter Uses ShellRoute But TSD Uses StatefulShellRoute

SDD Section 2.6 uses `StatefulShellRoute.indexedStack` with `StatefulShellBranch`. TSD Section 4.1 uses `ShellRoute` with a single `_shellNavigatorKey`. These are different GoRouter APIs with different behavior (StatefulShellRoute preserves tab state; ShellRoute does not).

**Impact:** Implementers need to know which pattern to follow. StatefulShellRoute (SDD) is correct for preserving tab state.

**Recommended Fix:** Update TSD Section 4.1 to use `StatefulShellRoute.indexedStack` with `StatefulShellBranch` per tab, matching SDD.

### W7. [SDD] No Cloud Function for Collab Status Transitions

The PRD specifies automatic status transitions: Pending -> Confirmed -> Active (when collab time arrives) -> Done (24 hours after). The SDD has no Cloud Function for transitioning confirmed collabs to Active or Active to Done.

**Impact:** These transitions won't happen automatically without implementation.

**Recommended Fix:** Add a scheduled Cloud Function `onCollabStatusTransition` that checks for collabs where `status == 'confirmed'` and scheduled time has arrived (-> Active), and where `status == 'active'` and 24 hours have elapsed (-> Done).

**Status:** ADDRESSED -- Spontaneous collabs add an `active -> inactive` transition lifecycle handled by the new `onSpontaneousCollabLifecycle` scheduled Cloud Function (every 5min). Planned collab transitions (`confirmed -> active -> completed`) are handled by `onCollabStatusTransition`. See SDD Section 5.4b for the spontaneous lifecycle function specification.

### W8. [TSD] Event Create Sheet Missing `startsAt` Field

TSD Section 3.4 Event Create Sheet widget tree shows name, vibe, duration, venue toggle, and visibility -- but no field for when the event starts. The SDD has `startsAt` as a required field on events.

**Impact:** Users cannot set event start time; unclear if events start "now" by default.

**Recommended Fix:** Either add a start time field to the Event Create Sheet, or document that `startsAt = now` (event starts immediately) and this is set automatically by the system.

---

## Suggestions (nice to have)

### S1. [TSD] Consider Defining Rive Animation Asset File Names

The TSD references several Rive animations (wave ripple, mutual wave celebration, collab confirmed confetti) but does not specify asset file names, download locations, or Rive artboard names.

**Recommended Fix:** Add a Rive assets table specifying file name, artboard, animation state machine, and location in the assets directory.

### S2. [PRD] Event Description Field Not in PRD

SDD Section 3.8 has a `description` field (max 280 chars) on events, but the PRD Event Create spec (Section 4.5) does not include a description field in the form.

**Recommended Fix:** Either add a description field to the PRD event creation form or mark it as optional/hidden in V1.

### S3. [SDD] Consider Adding Firebase Remote Config Details

SDD Section 1.3 architecture diagram shows Remote Config but no section details how it's used, what feature flags exist, or how they're managed.

**Recommended Fix:** Add a brief section documenting planned feature flags (e.g., `enable_video_calls`, `max_wave_per_hour`, `check_in_ttl_hours`).

### S4. [TSD] Consider Adding Error State Illustrations

The TSD specifies Lucide icons for empty states but does not specify error state illustrations. Some screens show generic "SnackBar with retry" without defining the error illustration or inline error layout.

### S5. [PRD] Bio Field Not Mentioned

SDD has a `bio` field on users (max 150 chars) but the PRD Profile section makes no mention of a bio field. It should either be added to the PRD or removed from the SDD.

---

## Cross-Document Inconsistencies

| # | Doc A | Doc B | Inconsistency |
|---|---|---|---|
| 1 | PRD 4.8: Max 4 profile vibes | SDD 3.2: Max 5 vibes | **FIXED** -- Aligned to 4 |
| 2 | PRD 4.5: Event name max 32 chars | SDD 3.8: Event name max 60 chars | **FIXED** -- Aligned to 32 |
| 3 | PRD 4.8: First name 1-20 chars | SDD 3.2: First name 1-30 chars | **FIXED** -- Aligned to 20 |
| 4 | PRD 4.2: No time-based auto-checkout | SDD 3.4/5.2: 4-hour TTL with expiry function | **FIXED** -- Aligned to PRD (proximity-based) |
| 5 | PRD 4.7/9.1: Call/Video is V1 Must Have | SDD 8.4: Call/Video deferred to V2 | **FIXED** -- Added V1 plan to SDD |
| 6 | PRD 4.9: 7 notification types | SDD 3.9: 6 notification types | **FIXED** -- Added missing types |
| 7 | TSD 3.5: WavesCubit (HydratedCubit) | SDD 9.2: WavesBloc (non-hydrated) | See W5 |
| 8 | TSD 4.1: ShellRoute | SDD 2.6: StatefulShellRoute | See W6 |
| 9 | PRD: No bio field mentioned | SDD 3.2: bio field (max 150 chars) | See S5 |
| 10 | PRD: No event description | SDD 3.8: description field (max 280 chars) | See S2 |

---

## Terminology Violations

| # | Document | Location | Issue |
|---|---|---|---|
| 1 | TSD | Section 5.1, lines 1872-1874 | Color tokens named "Reach Violet", "Reach Coral", "Reach Mint" -- should be "Roam Violet", "Roam Coral", "Roam Mint". The app name is Roam, not Reach. |
| 2 | TSD | Section 5.1, lines 1885-1887 | References to "Reach Coral" and "Reach Mint" in BRD color comparison table |
| 3 | TSD | Section 5.2, lines 1897-1899 | Dart constants named `reachViolet`, `reachCoral`, `reachMint` -- should be `roamViolet`, `roamCoral`, `roamMint` |
| 4 | TSD | Section 5.2, throughout FlexColorScheme config | All references to `reachViolet`, `reachCoral`, `reachMint` in code |
| 5 | TSD | Accessibility section, lines 2943-2947 | "Reach Coral", "Reach Mint", "Reach Violet" in contrast ratio table |

**Note:** The term "Reach" appears exclusively in the TSD's theming section. All three documents correctly use "Roam" as the app name in all other contexts. The "Reach" naming likely comes from the agent configuration files which reference the "Reach project."

**Status:** FIXED -- Renamed all "Reach" color token references to "Roam" in TSD.

---

## Passed Checks

### Completeness
- All 4 tabs (Discover, Waves, Collabs, Profile) fully specified across all 3 docs
- All 8 Firestore collections modeled in SDD with field-level detail
- All V1 Must Have features from BRD covered in PRD with acceptance criteria
- All user flows from PRD Section 5 are comprehensive and cover error paths
- All screens from PRD Section 3.2 have corresponding TSD specs (except Blocked Users)

### Architecture Compliance
- Feature-First BLoC pattern consistently followed across SDD and TSD
- No Firebase imports in domain/logic layer (SDD Section 2.4 rules enforced)
- Freezed sealed classes used for all models and states (SDD Section 9.1)
- No Riverpod, no Equatable (TSD Section 1.12 explicitly excludes them)
- AppLogger referenced (no print() anywhere)
- `AppException` hierarchy properly defined (SDD Section 10.1)

### UI Standards Compliance
- Skeletonizer used for all loading states in TSD (every screen spec includes skeleton layout)
- CachedNetworkImage specified for all network images in TSD
- Gap used for spacing throughout TSD widget trees (no SizedBox for margins)
- Empty states all use Lucide icons + message pattern
- Error handling uses BlocConsumer -> SnackBar pattern consistently
- flutter_animate used for loaded state transitions throughout
- Touch targets >= 44dp specified for all interactive elements

### Security
- Firestore security rules cover all 8 collections with proper auth checks
- No client hard deletes (all `allow delete: if false`)
- Server timestamps enforced via `hasField('createdAt')` checks
- Wave self-send prevention (`fromUserId != toUserId`)
- Collab participant validation (`userIds.size() == 2`)
- Message read access gated on collab confirmed/active/inactive/completed status; write access restricted to confirmed/active only
- Firebase App Check enforced (SDD Section 6.5)
- Input validation on both client and server

### Privacy
- No user lat/lng stored in Firestore (SDD Section 8.2 explicitly states location is device-only)
- First name only throughout (no last name field anywhere)
- Phone number stored but never displayed to other users
- Check-out removes visibility immediately (PRD Section 4.2)
- Venue-level proximity only (no user-to-user distance)

### Data Integrity
- Soft deletes enforced across all collections (with W1 exception for notifications)
- Server timestamps (`FieldValue.serverTimestamp()`) used for all creation/update timestamps
- One-active-check-in constraint enforced via transaction (SDD Section 3.4)
- Wave mutual detection uses transaction to prevent race conditions (SDD Section 5.4)
- Firestore indexes comprehensively defined for all query patterns
- Denormalization strategy documented with update mechanisms (SDD Section 3.10)

### Performance
- Performance budgets defined and achievable (PRD Section 6.1, SDD Section 1.5)
- Real-time vs one-time read patterns well-defined (SDD Section 7.1)
- Optimistic UI patterns defined for user-initiated actions (SDD Section 7.3)
- Map clustering for dense areas (TSD, SDD)
- Firestore cache hit target < 100ms via HydratedCubit

### Testing
- Testing strategy defined in TSD Section 12 with coverage targets
- Unit tests for all cubits/BLoCs specified
- Integration test flows for critical paths defined
- Golden tests for screen layouts

### Accessibility
- All TSD screen specs include Semantics labels for every interactive element
- WCAG 2.1 AA contrast ratios documented (TSD Section 14/5.1)
- Touch targets >= 44dp throughout
- Reduce Motion support mentioned (PRD Section 6.4)

---

## Metrics

| Metric | Count |
|---|---|
| **Total issues found** | 22 |
| **Critical** | 7 |
| **Warnings** | 8 |
| **Suggestions** | 5 |
| **Cross-doc inconsistencies** | 10 |
| **Terminology violations** | 5 (all in TSD theming section) |
| **Issues fixed in this audit** | 7 critical + 5 terminology = 12 |

---

## Fixes Applied

The following fixes were applied directly to the source documents during this audit:

### SDD.md Fixes
1. **C2:** Changed `expiresAt` description in `checkIns` collection to "Safety-net fallback: `checkedInAt + 24 hours`. Primary checkout is proximity-based per PRD." Updated `onCheckInExpiry` function description accordingly.
2. **C3:** Added `reports` collection schema, `blockedUsers` subcollection, security rules, and `onUserBlocked` Cloud Function.
3. **C4:** Added `collab_reminder` and `event_starting_soon` to notification type enum and FCM notification table. Added `onCollabReminder` and `onEventReminder` Cloud Functions.
4. **C5:** Updated `users.vibes` max from 5 to 4 and security rule from `<= 5` to `<= 4`.
5. **C6:** Updated `events.name` max from 60 to 32 and security rule from `isValidString('name', 1, 60)` to `isValidString('name', 1, 32)`.
6. **C7:** Updated `users.firstName` max from 30 to 20 and security rules from `isValidString('firstName', 1, 30)` to `isValidString('firstName', 1, 20)`.
7. **C1:** Updated Section 8.4 to include V1 implementation plan for Call/Video via Agora SDK.

### TSD.md Fixes
1. **Terminology:** Renamed all "Reach Violet/Coral/Mint" references to "Roam Violet/Coral/Mint" in Sections 5.1, 5.2, and accessibility contrast table. Renamed Dart constants from `reachViolet`/`reachCoral`/`reachMint` to `roamViolet`/`roamCoral`/`roamMint`.

### Spontaneous Collab Flow Updates (2026-03-20)

The following documents were updated to incorporate the spontaneous collab flow (auto-created on mutual wave, immediate chat, time-limited):

**SDD.md:**
1. Updated Section 1.2 Core Flow to show both spontaneous and planned paths
2. Added `origin`, `inactiveAt`, `expiresAt`, `parentCollabId` fields to collabs collection (Section 3.6)
3. Added `inactive` to collab status enum
4. Updated chat gating rules: active=open, inactive/completed=read-only, pending/declined/cancelled=locked
5. Added system message subtypes to messages collection (Section 3.7): `system_welcome`, `system_wind_down`, `system_inactive`, `system_plan_nudge`
6. Updated `onWaveMutualDetection` to auto-create spontaneous collab (Section 5.4)
7. Added `onSpontaneousCollabLifecycle` Cloud Function (Section 5.4b)
8. Updated Firestore security rules: messages read access expanded to include inactive/completed
9. Updated CollabsBloc state: now/planned/recent/past partitioning (Section 9.1)
10. Added `isReadOnly` field to ChatState (Section 9.1)

**architecture.md:** Updated feature modules, Firestore collections, chat gating rule, and Cloud Functions table.

**conventions.md:** Updated haptics ("Plan Collab" instead of "Send Collab") and chat gating key rule.

**IMPLEMENTATION_SESSIONS.md:** Updated Sessions 4.1-4.4 with spontaneous collab model fields, list partitioning, system message types, read-only chat state, and new `onSpontaneousCollabLifecycle` Cloud Function.

---

*End of audit report.*
