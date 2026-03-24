# Roam -- Implementation Sessions Guide

**Version:** 1.0
**Date:** 2026-03-18
**Purpose:** Session-by-session build plan for Roam V1 using Claude Code with custom agents
**Total Sessions:** 32
**Estimated Phases:** 10 (Phase 0--9)

---

## How to Use This Guide

Each session is one focused Claude Code conversation. Open Claude Code, select the specified agent, paste the prompt, and let the agent work. Verify the output before moving to the next session.

**Agents available:**

| Agent | Slug | Best For |
|---|---|---|
| Backend Architect & Developer | `orbit-backend` | Models, repos, cubits, BLoCs, Firebase, Cloud Functions, routing, DI |
| Mobile Designer | `general-purpose` | Theming, shared widgets, UI polish, animations, component library |
| Quality Assurance Auditor | `orbit-auditor` | Audits, tests, security reviews, pre-launch checks |
| Documentation Specialist | `docs-specialist` | Documentation updates, READMEs, changelogs |

> **Note:** The mobile-designer agent is invoked via the `general-purpose` agent type because it requires file editing capabilities that the designer agent type does not provide.

---

## Phase 0: Foundation

### Session 0.1 -- Flutter Project Creation and Scaffold - DONE

| Field | Value |
|---|---|
| **Goal** | Create the Flutter project with all dependencies, directory structure, and core utilities. |
| **Pre-requisites** | Flutter SDK >= 3.27.0 installed. Dart >= 3.6.0. Git initialized (done). |
| **Agent** | `orbit-backend` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/TSD.md Sections 1 (Technology Stack) and 2 (Project Structure), and Documentation/SDD.md Sections 2.1-2.5 (Architecture Design).

Create the Flutter project for Roam inside this repository:

1. Run `flutter create --org com.roamapp --project-name roam .` (or appropriate command for existing directory).

2. Replace pubspec.yaml with ALL dependencies from TSD Section 1 (1.1 through 1.11). Pin versions exactly as specified. Include dev_dependencies (build_runner, very_good_analysis, mocktail, bloc_test, golden_toolkit, freezed, json_serializable, injectable_generator). Add asset declarations for fonts (Syne, DM Sans, Space Mono) and a placeholder `assets/` directory.

3. Create the FULL directory structure from TSD Section 2 under lib/. Create every directory listed — features/{onboarding,discover,check_in,venue,events,waves,collabs,chat,profile,notifications,privacy} each with data/models/, data/repositories/, logic/, presentation/screens/, presentation/widgets/. Create core/{constants,enums,errors,extensions,utils,services} and shared/{theme,widgets,extensions}.

4. Create these core files with full implementations per SDD Section 10 and TSD:
   - lib/core/errors/app_exception.dart — Base AppException class with subtypes: NetworkException, AuthException, FirestoreException, ValidationException, LocationException, NotFoundException. Each has a userFriendlyMessage getter.
   - lib/core/errors/failure.dart — @freezed Failure sealed class with factory constructors matching each exception type.
   - lib/core/utils/app_logger.dart — AppLogger class wrapping dart:developer log(). Methods: info(), warning(), error(), debug(). Never use print().
   - lib/core/utils/validators.dart — Phone number validation (E.164), name validation (1-20 chars), vibe count validation (max 4).
   - lib/core/utils/debouncer.dart — Debouncer class with configurable duration, used for search input.
   - lib/core/constants/app_constants.dart — Wave TTL (2 hours), check-in safety net TTL (24 hours), max vibes (4), max event name (32 chars), max first name (20 chars), max message length (2000), max event attendees (50), proximity check interval (15 min).
   - lib/core/constants/firebase_constants.dart — Collection name strings: users, venues, checkIns, waves, collabs, messages, events, notifications, reports. Subcollection: blockedUsers.
   - lib/core/enums/ — Create vibe_type.dart, check_in_status.dart, wave_status.dart, collab_status.dart, event_visibility.dart enums per SDD Sections 3.2-3.8.
   - lib/core/extensions/context_extensions.dart — BuildContext extension for theme, colorScheme, textTheme, mediaQuery shortcuts.
   - lib/core/extensions/date_extensions.dart — DateTime extension for timeAgo(), formatShort(), isToday(), isTomorrow().
   - lib/core/extensions/string_extensions.dart — String extension for capitalize(), truncate(maxLength).

5. Create placeholder files:
   - lib/main.dart — Empty main() with TODO comment for Firebase init.
   - lib/app.dart — Empty MaterialApp.router placeholder.
   - lib/injection.dart — Placeholder for get_it configureDependencies().

6. Set up analysis_options.yaml to include very_good_analysis with any needed overrides.

7. Run `flutter pub get` and `dart run build_runner build --delete-conflicting-outputs`.

8. Run `flutter analyze` and fix ALL issues.

Build bottom-up: constants and enums first, then errors, then utils, then extensions.
```

**Expected output:**
- Complete Flutter project with all dependencies resolving
- Full directory tree matching TSD Section 2
- All core utility files implemented
- All enums matching SDD data model
- `flutter analyze` passes with zero issues

**Verification checklist:**
- [ ] `flutter pub get` succeeds
- [ ] `flutter analyze` shows no issues
- [ ] Directory structure matches TSD Section 2
- [ ] All enum values match SDD collection field constraints
- [ ] AppLogger has no `print()` calls
- [ ] AppConstants values match PRD/SDD (wave TTL = 2hr, max vibes = 4, max name = 20)

---

### Session 0.2 -- Firebase Project Setup - DONE

| Field | Value |
|---|---|
| **Goal** | Configure Firebase for dev environment with Firestore rules, indexes, Cloud Storage rules, and App Check. |
| **Pre-requisites** | **MANUAL:** Create a Firebase project named `roam-dev` in the Firebase Console (console.firebase.google.com). Enable Phone Authentication. Enable Firestore in test mode. Enable Cloud Storage. Enable Cloud Messaging. Register iOS and Android apps with bundle IDs. Download google-services.json and GoogleService-Info.plist. |
| **Agent** | `orbit-backend` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/SDD.md Sections 3 (Firestore Data Model), 4 (Security Rules), 5.14 (Cloud Functions Summary), 6.5 (App Check), and 14 (Infrastructure).

Set up Firebase for the Roam Flutter project:

1. Run `flutterfire configure` to generate firebase_options.dart for both iOS and Android platforms. If the CLI is not available, create the configuration files manually based on the Firebase project setup.

2. Update lib/main.dart:
   - Initialize Firebase with DefaultFirebaseOptions
   - Initialize HydratedBloc storage (path_provider)
   - Initialize get_it DI (call configureDependencies)
   - Set up AppLogger
   - Call runApp with the App widget
   - Wrap in proper error handling (FlutterError.onError, PlatformDispatcher.onError)

3. Create firebase/firestore.rules with the COMPLETE security rules from SDD Section 4. Include ALL helper functions and rules for: users, venues, checkIns, waves, collabs, messages, events, notifications, reports, and users/{uid}/blockedUsers.

4. Create firebase/firestore.indexes.json with ALL composite indexes from SDD Sections 3.3-3.10:
   - venues_by_type_and_count
   - checkins_active_by_venue, checkins_active_by_user, checkins_by_event, checkins_expired
   - waves_received, waves_sent, waves_mutual_check, waves_by_venue, waves_expired
   - collabs_by_user, collabs_by_user_recent
   - messages_by_collab, messages_unread
   - events_active, events_by_venue, events_by_creator
   - notifications_by_user, notifications_by_user_recent
   - reports_pending, reports_by_reporter

5. Create firebase/storage.rules:
   - Users can upload to their own path: users/{uid}/profile/* and users/{uid}/banner/*
   - Max file size: 5MB for profile photos, 10MB for banners
   - Content type must be image/jpeg or image/png
   - Any authenticated user can read any image (for displaying other users' photos)

6. Create firebase.json configuration file pointing to the rules and indexes files.

7. Create lib/core/services/firebase_service.dart — A wrapper that provides typed access to FirebaseFirestore.instance, FirebaseAuth.instance, FirebaseStorage.instance, and FirebaseMessaging.instance. Register as @lazySingleton via injectable.

8. Update lib/injection.dart with @InjectableInit annotation and proper setup.

9. Run `flutter analyze` and fix all issues.

Do NOT deploy rules yet — just create the files. Deployment is a manual step.
```

**Expected output:**
- `firebase_options.dart` generated
- `main.dart` fully initializes Firebase, DI, and HydratedBloc
- Complete Firestore security rules file
- Complete Firestore indexes JSON file
- Cloud Storage rules file
- `firebase.json` configuration

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] `main.dart` initializes Firebase, HydratedBloc, and DI in correct order
- [ ] Security rules cover all 9 collections + blockedUsers subcollection
- [ ] All composite indexes from SDD are present in indexes file
- [ ] Storage rules enforce file size limits (5MB profile, 10MB banner)
- [ ] No hardcoded Firebase project IDs in source code

---

### Session 0.3 -- Theming System - DONE

| Field | Value |
|---|---|
| **Goal** | Implement the complete Roam theming system with FlexColorScheme, typography, semantic tokens, and brand gradient. |
| **Pre-requisites** | Sessions 0.1 complete. |
| **Agent** | `general-purpose` (mobile-designer) |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/TSD.md Section 5 (Theming System) — specifically 5.1 (Color Token Systems), 5.2 (FlexColorScheme Configuration), and 5.3 (Typography Scale). Also read the brand guidelines in .claude/agents/mobile-designer.md for the authoritative color values and typography specs.

Implement the Roam theming system:

1. lib/shared/theme/color_tokens.dart:
   - Define all brand colors as static const Color values:
     - roamViolet: #6C3EFF (primary)
     - roamCoral: #FF5C5C (secondary)
     - roamMint: #3EFFD0 (tertiary)
     - ink: #0B0C14 (surface)
     - inkSurface: #12141F (elevated surfaces)
     - ink3: #1C1E2E (modal backgrounds)
     - silver: #A3A8C3 (secondary text)
     - cloudWhite: #F4F5FF (primary text)
   - Include container variants for each brand color (darker/lighter)

2. lib/shared/theme/app_theme.dart:
   - Implement darkTheme() and lightTheme() using FlexThemeData exactly as specified in TSD Section 5.2
   - Dark theme: ink background, FlexSchemeColor with roamViolet/roamCoral/roamMint
   - Light theme: warm cream (#FAF7F2) scaffold background, cloudWhite surface
   - FlexSubThemesData: chipRadius 100, cardRadius 16, dialogRadius 24, bottomSheetRadius 24, inputDecoratorRadius 12
   - Set fontFamily to 'DM Sans' as the base
   - Define the brandGradient as a static LinearGradient (135deg, Violet 0% -> Coral 60% -> Mint 100%)

3. lib/shared/theme/text_theme.dart:
   - Full TextTheme using Google Fonts:
     - Syne ExtraBold/Bold/SemiBold for display and headline levels
     - DM Sans Regular/Medium/SemiBold for body, title, and label levels
     - Space Mono Regular for labelSmall (metadata, tags, timestamps)
   - Exact sizes from TSD Section 5.3

4. lib/shared/theme/component_themes.dart:
   - Button themes matching brand guidelines: pill shape (borderRadius: 100), padding 13x28 standard / 9x20 small
   - Card theme: Ink Surface background, borderRadius 16, no elevation
   - Bottom sheet theme: borderRadius top 24, Ink Surface background
   - Chip theme: pill shape, 36dp height
   - Bottom navigation theme: 0 elevation, Ink background, Coral active, Silver inactive
   - Input decoration theme: outline border, borderRadius 12, Ink Surface fill
   - AppBar theme: Ink background, 0 elevation, no shadow

5. lib/shared/theme/brand_gradient.dart:
   - BrandGradient class with the LinearGradient
   - Helper method to create a ShaderMask for gradient text

6. Update lib/app.dart:
   - MaterialApp.router with theme: AppTheme.lightTheme(), darkTheme: AppTheme.darkTheme(), themeMode: ThemeMode.dark (dark-first per brand guidelines)
   - Apply the custom TextTheme

7. Run `flutter analyze` and fix all issues.

Use semantic color tokens throughout (theme.colorScheme.primary, etc.) — never hardcoded hex values in widget code.
```

**Expected output:**
- Complete theme files with dark and light mode
- All brand colors defined as semantic tokens
- Typography scale with Syne, DM Sans, Space Mono
- Component themes for buttons, cards, sheets, chips, nav bar, inputs, app bar
- Brand gradient utility

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] Dark theme uses Ink (#0B0C14) as scaffold background
- [ ] All 8 brand colors defined with correct hex values
- [ ] Button themes use pill shape (borderRadius: 100)
- [ ] Typography uses three font families (Syne, DM Sans, Space Mono)
- [ ] No hardcoded hex values in component_themes.dart (uses ColorTokens references)

---

### Session 0.4 -- GoRouter Navigation Setup - DONE

| Field | Value |
|---|---|
| **Goal** | Implement the complete GoRouter configuration with StatefulShellRoute, auth guards, and transition animations. |
| **Pre-requisites** | Sessions 0.1, 0.2 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/SDD.md Section 2.6 (Navigation Design) and Documentation/TSD.md Section 4 (Navigation Architecture) — specifically 4.1 (GoRouter Configuration), 4.2 (Route Guards), 4.4 (Transition Animations), and 4.5 (Bottom Navigation Bar).

IMPORTANT: Use StatefulShellRoute.indexedStack per SDD Section 2.6 (NOT ShellRoute from TSD 4.1 — the audit report W6 identified this as an inconsistency and SDD is authoritative).

Implement navigation:

1. lib/app.dart — Full GoRouter setup:
   - Use StatefulShellRoute.indexedStack with 4 StatefulShellBranch entries:
     - Branch 1: /discover with nested /discover/venue/:venueId and /discover/event/:eventId
     - Branch 2: /waves with nested /waves/sent/:waveId and /waves/mutual/:waveId
     - Branch 3: /collabs with nested /collabs/propose/:waveId, /collabs/incoming/:collabId, /collabs/confirmed/:collabId, /collabs/:collabId/chat
     - Branch 4: /profile with nested /profile/edit, /profile/notifications, /profile/privacy, /profile/blocked
   - Auth routes outside the shell: /onboarding/phone, /onboarding/profile, /onboarding/vibes, /onboarding/permissions
   - Use NoTransitionPage for tab-level routes
   - initialLocation: '/discover'

2. Auth guard redirect function:
   - Not authenticated and not on onboarding -> redirect to /onboarding/phone
   - Authenticated but not onboarded (isOnboarded == false) -> redirect to /onboarding/profile
   - Authenticated and onboarded but on onboarding route -> redirect to /discover
   - Otherwise: null (no redirect)

3. lib/shared/widgets/app_shell.dart:
   - Scaffold with BottomNavigationBar (4 tabs)
   - Tab items: Discover (Lucide compass), Waves (Lucide activity), Collabs (Lucide users), Profile (Lucide user)
   - Active color: Coral, Inactive color: Silver
   - Badge support on Waves and Collabs tabs (for unread counts — wire to placeholder values for now)
   - Tab bar height per brand guidelines, 0 elevation, Ink background

4. Transition animations:
   - Tab switching: NoTransitionPage (instant)
   - Push to detail: horizontal slide with spring physics (stiffness: 280, damping: 24)
   - Bottom sheet: spring physics
   - Full-screen modal: vertical slide up, 300ms ease-out

5. Create placeholder screens for EVERY route — each screen should be a Scaffold with a centered Text showing the screen name. This prevents navigation errors during development:
   - DiscoverScreen, VenueDetailScreen, WavesListScreen, WaveSentScreen, MutualWaveScreen, CollabsListScreen, CollabProposeScreen, CollabIncomingScreen, CollabConfirmedScreen, ChatScreen, ProfileScreen, EditProfileScreen, NotificationSettingsScreen, PrivacyScreen, BlockedUsersScreen, PhoneAuthScreen, NamePhotoScreen, VibeSelectionScreen, PermissionsScreen

6. Run `flutter analyze` and fix all issues.

Each placeholder screen goes in its correct feature directory per TSD Section 2.
```

**Expected output:**
- Complete GoRouter configuration with StatefulShellRoute
- Auth guard redirect logic
- AppShell with 4-tab bottom navigation
- Custom page transitions
- All 19 placeholder screens in correct feature directories

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] App builds and shows the bottom navigation with 4 tabs
- [ ] Tapping each tab navigates without errors
- [ ] Auth guard redirects unauthenticated users to /onboarding/phone
- [ ] StatefulShellRoute preserves tab state (not ShellRoute)
- [ ] All 19 placeholder screens exist in correct directories

---

### Session 0.5 -- Shared Component Library - DONE

| Field | Value |
|---|---|
| **Goal** | Build the complete shared widget library used across all features. |
| **Pre-requisites** | Sessions 0.1, 0.3 complete. |
| **Agent** | `general-purpose` (mobile-designer) |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/TSD.md Section 6 (Component Library) and all screen specifications in Section 3 (look at the widget trees for shared components that appear across multiple screens). Also read the brand guidelines in .claude/agents/mobile-designer.md for button styles, spacing, iconography, and motion specs.

Build the shared component library in lib/shared/widgets/. Every widget must:
- Be a StatelessWidget
- Use semantic color tokens (theme.colorScheme.*), never hardcoded hex
- Use Gap() for spacing, never SizedBox
- Include Semantics labels for accessibility
- Follow brand spacing scale (multiples of 4px)
- Use Lucide icons (lucide_icons package)

Create these widgets:

1. brand_gradient_text.dart — Text with brand gradient shader (Violet -> Coral -> Mint). Takes text, style params. Uses ShaderMask.

2. brand_gradient_button.dart — Primary CTA button. Pill shape (borderRadius: 100), brand gradient background, white text, DM Sans SemiBold 14, padding 13x28. Takes label, onTap, optional icon, optional isLoading (shows small CircularProgressIndicator inside button). 52dp default height. HapticFeedback.lightImpact() on press. Scale to 0.96 on press animation.

3. outline_button.dart — Pill button with 1.5px Violet border, transparent background, Violet text. Same padding as brand button. Takes label, onTap, optional icon, optional isSelected (fills with Violet 10% bg when selected).

4. ghost_button.dart — Pill button with rgba(255,255,255,0.07) background, Cloud White text. Takes label, onTap.

5. danger_button.dart — Pill button with rgba(255,92,92,0.15) background, 1.5px Coral border, Coral text. Takes label, onTap.

6. user_avatar.dart — Circular avatar using CachedNetworkImage. Takes imageUrl (nullable), radius (default 20), borderColor (optional), borderWidth (default 0). Shows Lucide user icon placeholder when imageUrl is null. Shows error icon on load failure.

7. user_row.dart — Row with UserAvatar (40px) + Gap(12) + Column(name in DM Sans Medium 16, subtitle in DM Sans 13 Silver) + trailing widget slot. Min height 56dp. Takes name, subtitle, photoUrl, trailing widget, onTap.

8. vibe_chip.dart — Single vibe chip. Pill shape, 36dp height, Lucide icon or emoji prefix, label in DM Sans 14. Has selected state (Violet border + Violet 10% bg) and unselected state (Silver border). Takes vibe enum value, isSelected, onTap.

9. vibe_picker.dart — Wrap of VibeChip widgets. Takes list of available vibes, set of selected vibes, max selectable (default 4), onVibeToggled callback. Shows toast when max reached.

10. venue_pin.dart — Map marker widget. Circular pin with vibe emoji center, count badge (Coral circle with white text) when count > 0. Takes venueName, vibeEmoji, checkInCount, isEvent (uses different styling for events — pink badge).

11. empty_state.dart — Centered column: Lucide icon (48px, Silver) + Gap(12) + Text message (DM Sans 14, Silver, centered) + optional CTA button below. Takes icon, message, optional buttonLabel and onButtonTap.

12. error_snackbar.dart — Static helper method that shows a SnackBar with Coral background, white text, optional retry action. Usage: ErrorSnackbar.show(context, message, onRetry).

13. loading_overlay.dart — Full-screen semi-transparent overlay with centered loading indicator. Uses Skeletonizer styling, not raw CircularProgressIndicator.

14. section_header.dart — Space Mono Regular 11px, uppercase, Silver color, tracking 1.2. Takes label string. Used for section dividers like "INCOMING", "YOUR VIBE RIGHT NOW", etc.

15. Create skeleton layouts in lib/shared/widgets/skeleton_layouts/:
    - discover_skeleton.dart — Map placeholder + search bar skeleton
    - venue_detail_skeleton.dart — Hero + name + chips + user rows
    - waves_list_skeleton.dart — Section header + 3 card skeletons per section
    - collabs_list_skeleton.dart — 3 sections with card skeletons
    - profile_skeleton.dart — Banner + avatar + name + chips + tiles
    - chat_skeleton.dart — Alternating left/right message bubble skeletons

Each skeleton uses Skeletonizer with Skeleton.leaf widgets matching the loaded layout structure per TSD screen specs.

Run `flutter analyze` and fix all issues.
```

**Expected output:**
- 15 shared widgets in `lib/shared/widgets/`
- 6 skeleton layouts in `lib/shared/widgets/skeleton_layouts/`
- All widgets use semantic tokens, Gap, Lucide icons, Semantics
- All interactive widgets have HapticFeedback where specified

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] All widgets are StatelessWidget (no StatefulWidget except where animation requires it)
- [ ] No hardcoded hex colors in any widget file
- [ ] All CachedNetworkImage uses have placeholder and errorWidget
- [ ] All buttons have Semantics labels
- [ ] Brand gradient button scales to 0.96 on press
- [ ] VibeChip matches 36dp height spec
- [ ] All skeleton layouts use Skeletonizer, not CircularProgressIndicator

---

## Phase 1: Auth and Onboarding

### Session 1.1 -- Phone Authentication - DONE

| Field | Value |
|---|---|
| **Goal** | Implement Firebase Phone Auth with OTP flow, AuthService, AuthCubit, and the phone auth screen. |
| **Pre-requisites** | Sessions 0.1--0.4 complete. **MANUAL:** Enable Phone Authentication in Firebase Console. Add test phone numbers for development. |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/SDD.md Section 6 (Authentication & Authorization) — specifically 6.1 (Phone Verification flow diagram), 6.2 (Session Management), 6.3 (Token Refresh), and 9.1 (Auth Feature state design). Read Documentation/TSD.md Section 3.17.1 (Phone Auth Screen widget tree). Read Documentation/PRD.md Section 4.1 (Authentication).

Implement phone authentication bottom-up:

1. lib/core/services/auth_service.dart:
   - @lazySingleton injectable
   - Wraps FirebaseAuth.instance
   - Methods: verifyPhoneNumber(phoneNumber) -> Stream<AuthState>, signInWithCredential(verificationId, smsCode), signOut(), deleteAccount(), getCurrentUser(), isAuthenticated getter
   - Phone verification uses FirebaseAuth.verifyPhoneNumber with codeSent, verificationCompleted, verificationFailed, codeAutoRetrievalTimeout callbacks
   - Token refresh: use user.getIdToken() (SDK handles auto-refresh)
   - On sign-in success, check if user document exists in Firestore users collection. Return whether this is a new user or existing.

2. lib/features/onboarding/data/models/user_model.dart:
   - @freezed UserModel matching SDD Section 3.2 users collection schema exactly:
     uid, firstName, photoUrl, bannerUrl, bio, vibes (List<String>), privacyFilter (List<String>), phoneNumber, fcmToken, isOnboarded, activeCheckInId, createdAt, updatedAt, deletedAt
   - Include fromFirestore(DocumentSnapshot) factory and toMap() method
   - Use Timestamp conversion for date fields

3. lib/features/onboarding/data/repositories/auth_repository.dart:
   - Abstract interface: createUserDocument(UserModel), getUserDocument(uid), updateUserDocument(uid, Map<String, dynamic>), checkUserExists(uid)
   - auth_repository_impl.dart: Firestore implementation using firebase_constants collection names. @LazySingleton(as: AuthRepository).

4. lib/features/onboarding/logic/auth_cubit.dart:
   - @injectable AuthCubit extends HydratedCubit<AuthState>
   - AuthState per SDD Section 9.1: initial, codeSent(verificationId), verifying, authenticated(user), unauthenticated, error(message)
   - Methods: sendVerificationCode(phoneNumber), verifyOtp(code), signOut()
   - On successful auth: check Firestore for existing user doc. If new user, stay on onboarding. If existing user with isOnboarded=true, emit authenticated.
   - Implement fromJson/toJson for HydratedCubit persistence (persist authenticated state so app skips auth on reopen)

5. lib/features/onboarding/presentation/screens/phone_auth_screen.dart:
   - Full implementation per TSD Section 3.17.1 widget tree
   - BrandGradientText for "Roam" logo
   - PhoneInputField widget with country code selector
   - OTP input that appears after code is sent (6 digits, auto-focus)
   - "Resend code" button (visible after code sent)
   - Error handling: show ErrorSnackbar on failures
   - Loading state: button shows internal spinner during verification
   - Animation specs from TSD: content fadeIn + slideY, OTP digits staggered fadeIn + scale

6. lib/features/onboarding/presentation/widgets/phone_input_field.dart:
   - Country code dropdown + phone number TextField
   - Validation using validators.dart

7. lib/features/onboarding/presentation/widgets/otp_input.dart:
   - 6 individual digit fields with auto-advance focus
   - Auto-submit when all 6 digits entered

8. Update GoRouter auth guard to use AuthCubit state.

9. Run build_runner, then flutter analyze. Fix all issues.
```

**Expected output:**
- AuthService wrapping Firebase Phone Auth
- UserModel with Firestore serialization
- AuthRepository with Firestore implementation
- AuthCubit with HydratedCubit persistence
- Phone auth screen with OTP flow
- Phone input and OTP input widgets

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] `dart run build_runner build` succeeds (freezed generates correctly)
- [ ] AuthCubit states match SDD Section 9.1 exactly
- [ ] UserModel fields match SDD Section 3.2 users collection schema
- [ ] Phone input validates E.164 format
- [ ] OTP input auto-submits on 6 digits
- [ ] Auth guard correctly redirects based on auth state
- [ ] No print() statements (uses AppLogger)

---

### Session 1.2 -- Onboarding Flow - DONE

| Field | Value |
|---|---|
| **Goal** | Implement the complete onboarding flow: name + photo, vibe selection, permissions, and welcome. |
| **Pre-requisites** | Session 1.1 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/TSD.md Section 3.17 (Onboarding Screens) — all subsections 3.17.2 (Name + Photo), 3.17.3 (Vibe Selection), 3.17.4 (Permissions). Read Documentation/PRD.md Section 4.1 (Authentication) and 4.8 (Profile — for vibe list and name constraints). Read Documentation/SDD.md Section 3.2 (users collection) for field constraints.

Implement the onboarding flow bottom-up:

1. lib/features/onboarding/logic/onboarding_cubit.dart:
   - @injectable OnboardingCubit extends Cubit<OnboardingState>
   - OnboardingState (@freezed): initial, settingProfile(step: int), uploadingPhoto, savingProfile, complete, error(message)
   - Tracks: firstName, photoFile, selectedVibes, locationPermissionGranted, notificationPermissionGranted
   - Methods: setName(name), setPhoto(File), toggleVibe(VibeType), requestLocationPermission(), requestNotificationPermission(), completeOnboarding()
   - completeOnboarding(): uploads photo to Cloud Storage (users/{uid}/profile/photo.jpg), creates/updates user document in Firestore with all fields, sets isOnboarded = true, saves FCM token

2. lib/core/services/location_service.dart:
   - @lazySingleton, wraps geolocator package
   - Methods: requestPermission(), checkPermission(), getCurrentPosition(), getDistanceBetween(lat1, lng1, lat2, lng2)
   - Returns permission status enum

3. lib/core/services/permission_service.dart:
   - @lazySingleton, wraps permission_handler
   - Methods: requestLocationPermission(), requestNotificationPermission(), requestCameraPermission()
   - Returns granted/denied/permanentlyDenied status

4. lib/features/onboarding/presentation/screens/name_photo_screen.dart:
   - Per TSD Section 3.17.2 widget tree
   - "What's your name?" title in Syne Bold 24
   - PhotoPickerCircle (80px, dashed border, camera icon) — taps open image_picker
   - First name TextField with validation (1-20 chars per PRD 4.8)
   - "Next ->" BrandGradientButton, enabled when name is valid and photo is selected
   - Animations: content fadeIn + slideY

5. lib/features/onboarding/presentation/screens/vibe_selection_screen.dart:
   - Per TSD Section 3.17.3 widget tree
   - "Pick your vibes" title
   - "Choose at least 2. You can change these anytime." subtitle
   - VibePicker with all 10 vibes from PRD Section 4.8: Building, Sprinting, Coffee, Open to meet, Music, Reading, Running, Foodie, Gaming, Creative
   - Counter: "$count selected" text
   - "Next ->" enabled when count >= 2, max 4
   - Use shared VibePicker widget from Session 0.5

6. lib/features/onboarding/presentation/screens/permissions_screen.dart:
   - Per TSD Section 3.17.4 widget tree
   - "Almost there!" title
   - PermissionTile for Location and Notifications
   - Each tile shows granted (Mint checkmark) or pending (outline button to request)
   - Permission granted animation: checkmark scale(begin: 0, curve: elasticOut) + Mint flash
   - "Start Roaming ->" enabled when location permission is granted (notifications optional)
   - On completion: save user doc, navigate to /discover

7. lib/features/onboarding/presentation/widgets/photo_picker_circle.dart:
   - Circular dashed border container, camera icon center
   - On tap: show bottom sheet with "Take photo" and "Choose from library" options (image_picker)
   - After selection: show image_cropper for circle crop
   - Display selected photo with CachedNetworkImage pattern (but local file)

8. Add animated linear progress bar at top of each onboarding screen (step 1/4, 2/4, 3/4, 4/4).

9. Onboarding page transitions: horizontal slide with spring physics (stiffness: 280, damping: 24).

10. Run build_runner, then flutter analyze. Fix all issues.
```

**Expected output:**
- OnboardingCubit managing multi-step flow
- LocationService and PermissionService
- Three onboarding screens fully implemented
- PhotoPickerCircle with camera/gallery selection and cropping
- Progress bar across onboarding steps
- Spring physics page transitions

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] Name validation enforces 1-20 character limit
- [ ] Vibe selection allows min 2, max 4
- [ ] Photo picker offers both camera and gallery options
- [ ] Location permission request triggers native OS dialog
- [ ] "Start Roaming" is disabled until location permission granted
- [ ] Completing onboarding creates user document in Firestore with all fields
- [ ] User document has isOnboarded = true after completion
- [ ] FCM token is saved to user document
- [ ] Progress bar advances across screens (1/4 -> 4/4)

---

## Phase 2: Core Discovery Loop

### Session 2.1 -- Google Places API Integration and Venue Data Layer - DONE

| Field | Value |
|---|---|
| **Goal** | Implement the Google Places API integration, venue data model, venue repository with Firestore caching, and location service. |
| **Pre-requisites** | Sessions 0.1--0.2 complete. **MANUAL:** Enable Google Places API and Google Maps SDK in Google Cloud Console. Create API keys restricted by platform (bundle ID for iOS, package name for Android). Add API keys to the project (iOS Info.plist, Android AndroidManifest.xml). |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/SDD.md Section 3.3 (venues collection), 8.1 (Google Maps SDK), 8.2 (Google Places API), and 11 (Caching Strategy). Read Documentation/TSD.md Section 1.9 (Maps & Location packages).

Implement the venue data layer bottom-up:

1. lib/core/constants/api_constants.dart:
   - Google Places API base URL
   - Default search radius (5000 meters)
   - Max venues per search (20)
   - Place types to search: restaurant, bar, cafe, park, library, gym, night_club, shopping_mall
   - Autocomplete debounce duration (300ms)
   - Venue data refresh interval (7 days)

2. lib/features/discover/data/models/venue_model.dart:
   - @freezed VenueModel matching SDD Section 3.3 venues collection exactly:
     placeId, name, address, location (GeoPoint), viewport, types, photoReference, activeCheckInCount, lastRefreshedAt, createdAt, updatedAt
   - fromFirestore(DocumentSnapshot) and toMap()
   - Helper: distanceFrom(double lat, double lng) using Haversine formula

3. lib/features/discover/data/models/map_pin_data.dart:
   - @freezed MapPinData: placeId, name, location (LatLng), checkInCount, isEvent, vibeEmoji

4. lib/features/discover/data/models/venue_preview.dart:
   - @freezed VenuePreview: placeId, name, address, distance, checkInCount, hasActiveEvent, photoUrl

5. lib/features/discover/data/repositories/venue_repository.dart:
   - Abstract interface with methods:
     - searchNearby(lat, lng, radiusMeters, {type}) -> Future<List<VenueModel>>
     - getVenueDetail(placeId) -> Future<VenueModel>
     - autocomplete(query, lat, lng) -> Future<List<PlacePrediction>>
     - getVenuesInBounds(LatLngBounds) -> Future<List<VenueModel>>
     - cacheVenue(VenueModel) -> Future<void>
     - getCachedVenue(placeId) -> Future<VenueModel?>

6. lib/features/discover/data/repositories/venue_repository_impl.dart:
   - @LazySingleton(as: VenueRepository)
   - Uses Dio for Google Places API calls (searchNearby, placeDetails, autocomplete)
   - Caching strategy per SDD Section 8.2:
     a. Check Firestore venues collection first
     b. If venue exists and lastRefreshedAt < 7 days ago, return cached
     c. If stale or missing, call Google Places API, cache result in Firestore, return
   - Session tokens for autocomplete billing optimization
   - Autocomplete debounced at 300ms (handled in the repository or cubit)
   - Photo URL construction from photoReference
   - Privacy: user lat/lng is NEVER written to Firestore (device-only for distance calc)

7. Create a Dio client configuration:
   - lib/core/services/api_client.dart
   - Configured Dio instance with timeouts, logging interceptor (using AppLogger)
   - Google Places API key from environment config (not hardcoded)

8. Update location_service.dart if needed:
   - Ensure getCurrentPosition() returns high-accuracy position
   - Add getDistanceBetween() using geolocator's distanceBetween()
   - Add isWithinProximity(venueLat, venueLng, radiusMeters) method

9. Run build_runner, then flutter analyze. Fix all issues.
```

**Expected output:**
- VenueModel, MapPinData, VenuePreview freezed models
- VenueRepository interface and Firestore + Places API implementation
- API client configuration with Dio
- Complete caching strategy (Firestore-first, API fallback)

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] VenueModel fields match SDD Section 3.3 exactly
- [ ] Places API calls use session tokens for autocomplete
- [ ] Caching checks Firestore before calling Places API
- [ ] User lat/lng is never sent to Firestore (device-only)
- [ ] API key is loaded from config, not hardcoded
- [ ] Photo URL is correctly constructed from photoReference

---

### Session 2.2 -- Discover Map Screen - DONE

| Field | Value |
|---|---|
| **Goal** | Implement the Discover Map screen with Google Maps, venue pins, event pins, user location, and search. |
| **Pre-requisites** | Sessions 0.3--0.5, 2.1 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/TSD.md Section 3.1 (Discover Map Screen — full widget tree, state, loading, empty, animation, accessibility specs). Read Documentation/SDD.md Section 9.1 (Discover Feature state design — DiscoverBloc events and states).

Implement the Discover Map screen bottom-up:

1. lib/features/discover/logic/discover_cubit.dart (or discover_bloc.dart per SDD):
   - @injectable DiscoverBloc extends Bloc<DiscoverEvent, DiscoverState>
   - Events per SDD Section 9.1: started, mapMoved(LatLngBounds), venueSelected(venueId), searchQueryChanged(query)
   - State: venues list, nearbyEvents list, isLoading, error, userLocation
   - On started: get user location, search nearby venues, emit loaded
   - On mapMoved: fetch venues in new bounds from repository
   - On searchQueryChanged: debounce 300ms (restartable transformer), call autocomplete
   - Inject VenueRepository and LocationService

2. lib/features/discover/logic/map_controller_cubit.dart:
   - Manages GoogleMapController reference
   - Methods: animateToPosition(LatLng), animateToBounds(LatLngBounds), zoomIn(), zoomOut()
   - Tracks current camera position and zoom level

3. lib/features/discover/presentation/screens/discover_screen.dart:
   - Full implementation per TSD Section 3.1 widget tree:
     - Scaffold body: Stack with GoogleMap (full-screen), SearchBarWidget (top), MapLegend (top-left below search), FAB (bottom-right above tab bar)
     - GoogleMap: custom styling for Roam brand, VenuePin markers per venue, EventPin markers (pink badge), UserLocationDot (pulsing Coral dot)
     - Custom map style JSON matching dark/Ink aesthetic
   - BlocBuilder for DiscoverBloc state
   - Loading state: Skeletonizer overlay (use discover_skeleton.dart from Session 0.5)
   - Empty state: map with no pins, centered overlay per TSD spec
   - Error state: Coral SnackBar with retry

4. lib/features/discover/presentation/widgets/search_bar_widget.dart:
   - Frosted glass Container (ClipRect + BackdropFilter)
   - TextField with "Find a venue or event..." placeholder
   - 48dp height, borderRadius 24
   - Debounces input, dispatches searchQueryChanged event
   - Shows autocomplete results dropdown when typing
   - Semantics: label 'Search for venues or events'

5. lib/features/discover/presentation/widgets/map_legend.dart:
   - Small Row below search bar: venue dot + "Venue", event dot + "Event"
   - Semantics label per TSD

6. lib/features/discover/presentation/widgets/create_event_fab.dart:
   - FloatingActionButton, Coral color, calendar Lucide icon
   - Semantics: 'Create a new event'
   - On tap: opens event create sheet (placeholder for now)
   - Animation: fadeIn(delay: 200ms) + scale(begin: 0.8)

7. Pin rendering:
   - Convert VenueModel list to custom BitmapDescriptor markers
   - Use VenuePin widget from shared components, render to BitmapDescriptor
   - Cluster markers when > 20 visible at current zoom (basic clustering)
   - Pin tap: dispatch venueSelected, show venue preview sheet

8. Animation specs from TSD:
   - Pins appear: fadeIn(300ms) + scale(begin: 0.5, end: 1.0, curve: elasticOut)
   - Search bar: fadeIn(200ms) + slideY(begin: -0.1)
   - FAB: fadeIn(delay: 200ms) + scale(begin: 0.8)

9. Run build_runner, then flutter analyze. Fix all issues.
```

**Expected output:**
- DiscoverBloc with venue loading, map movement, search
- MapControllerCubit for camera control
- Full Discover screen with Google Maps integration
- Search bar with autocomplete
- Map legend and Create Event FAB
- Custom venue/event pins on map

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] Map renders with user location dot
- [ ] Venue pins appear on map from Firestore/Places API data
- [ ] Search bar debounces input at 300ms
- [ ] Pin tap triggers venue preview (placeholder for now)
- [ ] FAB is positioned bottom-right above tab bar
- [ ] Loading state uses Skeletonizer, not CircularProgressIndicator
- [ ] All interactive elements have Semantics labels

---

### Session 2.3 -- Venue Preview Sheet and Venue Detail Screen - DONE

| Field | Value |
|---|---|
| **Goal** | Implement the Venue Preview bottom sheet and the full Venue Detail screen with people list and vibe picker. |
| **Pre-requisites** | Sessions 2.1--2.2 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/TSD.md Section 3.2 (Venue Preview Sheet) and 3.3 (Venue Detail Screen) — full widget trees, states, loading, empty, animation, accessibility. Read Documentation/SDD.md Section 9.1 (Venue Feature state design) and Section 3.4 (checkIns collection for people list data).

Implement bottom-up:

1. lib/features/venue/data/models/venue_detail.dart:
   - @freezed VenueDetail: venue (VenueModel), activeCheckIns (List<CheckInModel>), activeEvents (List<EventModel>), isUserCheckedIn, userDistance

2. lib/features/check_in/data/models/check_in_model.dart:
   - @freezed CheckInModel matching SDD Section 3.4 exactly: id, userId, venueId, eventId, vibe, status, venueName, userName, userPhotoUrl, checkedInAt, expiresAt, checkedOutAt, deletedAt
   - fromFirestore and toMap

3. lib/features/venue/logic/venue_detail_cubit.dart:
   - @injectable VenueDetailCubit extends Cubit<VenueDetailState> (or BLoC per SDD)
   - States per SDD: initial, loading, loaded(venue, activeCheckIns, activeEvents), error
   - On load: fetch venue detail, subscribe to real-time checkIns stream at this venue
   - Real-time: activeCheckIns uses Firestore stream (emit.forEach) — people arriving/leaving update live
   - Filter out blocked users from the people list

4. lib/features/venue/logic/vibe_picker_cubit.dart:
   - Manages the user's current vibe selection at a venue
   - Tracks selected vibe, emits to update check-in document if already checked in

5. lib/features/venue/presentation/sheets/venue_preview_sheet.dart:
   - DraggableScrollableSheet per TSD Section 3.2 widget tree
   - Shows: venue icon, name, status badge, neighborhood, distance, people count
   - "Happening Now" EventBannerCard if active event exists
   - Proximity-gated check-in CTA:
     - Within proximity: BrandGradientButton "Check in here"
     - Outside proximity: disabled button "Too far to check in" + lock icon message
   - Sheet entrance: spring physics slide up
   - Close button (X icon, 44pt target)
   - Semantics labels per TSD

6. lib/features/venue/presentation/screens/venue_detail_screen.dart:
   - CustomScrollView with SliverAppBar per TSD Section 3.3 widget tree
   - Hero image with parallax effect (CachedNetworkImage)
   - Venue name, status badge, neighborhood, distance
   - EventBannerCard if active event
   - "YOUR VIBE RIGHT NOW" section with VibePicker
   - "$count PEOPLE HERE" section with ListView of UserRow widgets
   - Each UserRow has Wave button ("Wave" outline pill, Coral icon + text)
   - Wave button taps dispatch wave action (placeholder for now)
   - Loading: venue_detail_skeleton from Session 0.5
   - Empty people state: Lucide users icon + "No one here yet. Be the first to check in!"
   - Animation specs from TSD: vibe chips staggered fadeIn + slideX, people list staggered fadeIn + slideY
   - Back button: circle with frosted glass background

7. lib/features/venue/presentation/widgets/:
   - venue_hero_image.dart — CachedNetworkImage with parallax SliverAppBar
   - event_banner_card.dart — Card showing event name (Coral), creator, time left, join button
   - people_list.dart — ListView.builder of UserRow with wave buttons
   - proximity_badge.dart — Badge showing "Checked in" (Mint bg) when user is checked in

8. Wire venue preview sheet to Discover screen: tapping a venue pin shows the sheet.
9. Wire venue detail: tapping "Check in here" or navigating from sheet goes to /discover/venue/:venueId.

10. Run build_runner, then flutter analyze. Fix all issues.
```

**Expected output:**
- VenueDetail and CheckInModel freezed models
- VenueDetailCubit with real-time check-in stream
- VibePickerCubit for vibe selection
- Venue preview bottom sheet with proximity-gated CTA
- Full venue detail screen with people list and vibe picker
- Venue-specific widgets (hero, event banner, people list, proximity badge)

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] Venue preview sheet opens on pin tap with spring animation
- [ ] Check-in CTA is disabled when user is outside proximity
- [ ] People list updates in real-time via Firestore stream
- [ ] Wave button appears next to each user in people list
- [ ] VibePicker allows selecting/changing vibe
- [ ] Loading states use Skeletonizer
- [ ] Empty state shows when no people are checked in
- [ ] Blocked users are filtered from the people list

---

### Session 2.4 -- Check-In System - DONE

| Field | Value |
|---|---|
| **Goal** | Implement the check-in flow: proximity validation, single active check-in enforcement, auto-checkout on new check-in, vibe selection. |
| **Pre-requisites** | Sessions 2.1--2.3 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/PRD.md Section 4.2 (Check-In — all business rules, acceptance criteria, edge cases). Read Documentation/SDD.md Section 3.4 (checkIns collection), 3.12 (Denormalization — activeCheckInCount), 5.2 (Check-In Safety-Net Expiry function). Read Documentation/SDD.md Section 9.1 (Check-In Feature state design).

Implement check-in bottom-up:

1. lib/features/check_in/data/repositories/check_in_repository.dart:
   - Abstract interface:
     - checkIn(userId, venueId, vibe, venueName, userName, userPhotoUrl) -> Future<CheckInModel>
     - checkOut(checkInId) -> Future<void>
     - getActiveCheckIn(userId) -> Future<CheckInModel?>
     - getCheckInsAtVenue(venueId) -> Stream<List<CheckInModel>>
     - updateVibe(checkInId, newVibe) -> Future<void>

2. lib/features/check_in/data/repositories/check_in_repository_impl.dart:
   - @LazySingleton(as: CheckInRepository)
   - checkIn() must:
     a. Verify user is within proximity of venue (LocationService.isWithinProximity)
     b. Check for existing active check-in via Firestore query
     c. If active check-in exists at DIFFERENT venue: set previous to status='checkedOut', decrement old venue's activeCheckInCount
     d. Create new check-in document with status='active', expiresAt = now + 24 hours (safety net per SDD C2 fix)
     e. Increment venue's activeCheckInCount
     f. Update user's activeCheckInId
     g. All in a Firestore transaction (atomic)
   - getCheckInsAtVenue(): real-time stream, filter status='active', order by checkedInAt DESC
   - checkOut(): set status='checkedOut', checkedOutAt=serverTimestamp, decrement venue count, clear user's activeCheckInId — all in transaction

3. lib/features/check_in/logic/check_in_cubit.dart:
   - @injectable CheckInCubit extends Cubit<CheckInState>
   - States per SDD: initial, selectingVibe(venue), checkingIn, checkedIn(checkIn), error(message)
   - Methods: initiateCheckIn(venue), selectVibeAndCheckIn(venue, vibe), checkOut(), updateVibe(newVibe)
   - Proximity validation before check-in attempt
   - Optimistic UI: navigate to venue detail immediately, rollback on failure

4. lib/features/check_in/presentation/widgets/check_in_button.dart:
   - Contextual button:
     - Not checked in + within proximity: BrandGradientButton "Check in here"
     - Not checked in + too far: disabled button "Too far to check in" with lock icon
     - Already checked in at THIS venue: Mint outline button "Checked in" with checkmark
     - Already checked in at ANOTHER venue: BrandGradientButton "Check in here" (auto-checkouts previous)
   - HapticFeedback.mediumImpact() on successful check-in

5. lib/features/check_in/presentation/widgets/proximity_indicator.dart:
   - Shows distance to venue
   - Green/Mint when within proximity, Silver when too far
   - Shake animation (Coral, 3 cycles, 6px) when user tries to check in from too far

6. Background proximity re-validation:
   - Per PRD Section 4.2.1: while checked in, periodic proximity check every 15 minutes
   - If user is outside venue footprint for 30 minutes, auto-checkout
   - Implement as a Timer in CheckInCubit that runs while there's an active check-in
   - Uses LocationService.isWithinProximity() on each check

7. Wire check-in to venue preview sheet and venue detail screen.

8. Run build_runner, then flutter analyze. Fix all issues.
```

**Expected output:**
- CheckInRepository with transactional check-in/check-out
- CheckInCubit with proximity validation and auto-checkout
- Check-in button with contextual states
- Proximity indicator widget
- Background proximity re-validation timer
- Integration with venue screens

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] Check-in creates document with status='active' and expiresAt = now + 24h
- [ ] Previous check-in is auto-checked-out when checking in at new venue
- [ ] Venue activeCheckInCount increments/decrements correctly (transaction)
- [ ] User's activeCheckInId updates atomically
- [ ] Proximity validation blocks check-in when too far
- [ ] Background re-validation timer runs every 15 minutes
- [ ] Check-in button shows correct state based on context

---

## Phase 3: Connection Loop

### Session 3.1 -- Wave System Data and Logic - DONE

| Field | Value |
|---|---|
| **Goal** | Implement the wave data model, repository, BLoC, and send/receive wave logic. |
| **Pre-requisites** | Sessions 2.1--2.4 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/PRD.md Section 4.3 (Waves — all business rules, acceptance criteria, edge cases). Read Documentation/SDD.md Section 3.5 (waves collection), 5.1 (Wave Expiry), 5.4 (Wave Mutual Detection onWaveCreated), 9.1 (Waves Feature state design). Read Documentation/SDD.md Section 3.11 (blockedUsers) for block checking.

Implement waves bottom-up:

1. lib/features/waves/data/models/wave_model.dart:
   - @freezed WaveModel matching SDD Section 3.5 exactly: id, fromUserId, toUserId, venueId, status, fromUserName, fromUserPhotoUrl, toUserName, toUserPhotoUrl, venueName, createdAt, expiresAt, mutualAt, deletedAt
   - fromFirestore and toMap
   - Helper: isExpired getter, isMutual getter, timeRemaining getter

2. lib/features/waves/data/repositories/wave_repository.dart:
   - Abstract interface:
     - sendWave(fromUser, toUser, venueId, venueName) -> Future<WaveModel>
     - dismissWave(waveId) -> Future<void>
     - getReceivedWaves(userId) -> Stream<List<WaveModel>>
     - getSentWaves(userId) -> Stream<List<WaveModel>>
     - getMutualWaves(userId) -> Stream<List<WaveModel>>
     - checkExistingWave(fromUserId, toUserId, venueId) -> Future<WaveModel?>

3. lib/features/waves/data/repositories/wave_repository_impl.dart:
   - @LazySingleton(as: WaveRepository)
   - sendWave():
     a. Check if blocked (query blockedUsers subcollection)
     b. Check if wave already exists from this user to target at this venue
     c. Verify both users are checked in at the same venue
     d. Create wave document with status='sent', expiresAt = now + 2 hours
     e. Mutual detection is handled by onWaveCreated Cloud Function (SDD Section 5.4), NOT client-side
   - getReceivedWaves(): Firestore stream, filter toUserId==currentUser, status in ['sent', 'mutual'], not expired, ordered by createdAt DESC
   - getSentWaves(): same but fromUserId==currentUser
   - getMutualWaves(): filter status=='mutual'
   - Apply privacy filter: only show waves from users whose vibe matches the user's privacyFilter (if set)

4. lib/features/waves/logic/waves_bloc.dart:
   - @injectable WavesBloc extends Bloc<WavesEvent, WavesState>
   - Events per SDD: started, waveSent(toUserId, venueId), waveDismissed(waveId)
   - States: initial, loading, loaded(received, sent, mutual), error(message)
   - On started: subscribe to all three streams (received, sent, mutual) using emit.forEach
   - On waveSent: optimistic UI — add to sent list immediately, call repository, rollback on failure
   - On waveDismissed: optimistic UI — remove from list, update status to 'dismissed'

5. lib/features/waves/logic/wave_action_cubit.dart:
   - Handles individual wave actions from venue detail screen
   - sendWave(toUserId, venueId, venueName): validates, calls repository, navigates to wave sent screen
   - Used by the Wave button on UserRow in venue detail

6. Privacy filter gating:
   - When rendering the Wave button on venue detail, check if the target user's vibe matches the current user's privacyFilter
   - If privacyFilter is empty (default), show wave button for everyone
   - If privacyFilter is set, disable wave button for users whose vibe doesn't match

7. Run build_runner, then flutter analyze. Fix all issues.
```

**Expected output:**
- WaveModel with Firestore serialization
- WaveRepository with real-time streams and send/dismiss logic
- WavesBloc with three concurrent streams
- WaveActionCubit for individual wave actions
- Privacy filter gating on wave buttons

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] WaveModel fields match SDD Section 3.5 exactly
- [ ] Wave creation sets expiresAt = now + 2 hours
- [ ] sendWave checks for blocked users before creating
- [ ] sendWave verifies both users are checked in at same venue
- [ ] Duplicate wave prevention (same from/to/venue combination)
- [ ] Real-time streams for received, sent, mutual waves
- [ ] Optimistic UI for wave send and dismiss
- [ ] Privacy filter disables wave button for non-matching vibes

---

### Session 3.2 -- Waves List Screen and Wave Screens - DONE

| Field | Value |
|---|---|
| **Goal** | Implement the Waves List screen (Incoming/Sent tabs), Wave Sent confirmation screen, and Mutual Wave celebration screen. |
| **Pre-requisites** | Session 3.1 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/TSD.md Sections 3.5 (Waves List Screen), 3.6 (Wave Sent Screen), and 3.7 (Mutual Wave Screen) — full widget trees, states, loading, empty, animation, accessibility specs.

Implement all three screens:

1. lib/features/waves/presentation/screens/waves_list_screen.dart:
   - Per TSD Section 3.5 widget tree exactly
   - Header: "Waves" + wave emoji, subtitle "Incoming and sent"
   - CustomScrollView with two SliverList sections: "Incoming" and "Sent"
   - WaveCard for each wave:
     - Left border: 3px Mint if mutual, 3px Coral if received
     - UserAvatar (44px) + name + venue/context + time ago
     - Status badge: "Mutual -- Collab available" (Mint) / "Waved at you" (Coral) / "Waiting for wave back" (Coral muted)
   - Mutual wave cards are tappable -> navigate to mutual wave screen
   - Received wave cards are tappable -> navigate to venue detail
   - BlocBuilder on WavesBloc
   - Loading: waves_list_skeleton
   - Empty: Lucide hand-wave (64px, Silver) + "No waves yet. Check in at a venue to start waving!"
   - Animation: cards staggered fadeIn(300ms) + slideX(begin: 0.05), 80ms interval

2. lib/features/waves/presentation/screens/wave_sent_screen.dart:
   - Per TSD Section 3.6 widget tree
   - Confirmation screen after sending a wave
   - Wave emoji with Rive ripple animation (or flutter_animate fallback: concentric rings)
   - "Wave sent to $name!" title
   - Info cards: expiry time, mutual wave explanation, chat unlock explanation
   - "Back to venue" ghost button
   - Stateless (receives data via route params)
   - Staggered entrance animations per TSD spec

3. lib/features/waves/presentation/screens/mutual_wave_screen.dart:
   - Per TSD Section 3.7 widget tree
   - Celebration screen when a wave becomes mutual
   - Two user avatars overlapping with handshake emoji between them
   - Mint glow ring animation
   - "It's a mutual wave!" title
   - "You and $name both waved. Chat is now open!" subtitle
   - No user interaction required — auto-navigates to `/collabs/:collabId/chat` after 2s celebration
   - Rive celebration animation (or flutter_animate fallback: Mint particles)
   - Staggered entrance animations per TSD spec

4. lib/features/waves/presentation/widgets/:
   - wave_card.dart — Reusable card per TSD spec
   - wave_status_badge.dart — Status indicator (Mint for mutual, Coral for received/sent)
   - mutual_wave_celebration.dart — Animation container for the mutual wave effect

5. Run flutter analyze and fix all issues.
```

**Expected output:**
- Waves list screen with Incoming/Sent sections
- Wave sent confirmation screen with animation
- Mutual wave celebration screen with auto-navigate to chat
- Wave card and status badge widgets

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] Waves list shows Incoming and Sent sections separately
- [ ] Mutual waves have Mint left border, received have Coral
- [ ] Empty state shows when no waves exist
- [ ] Wave sent screen displays expiry info (2 hours)
- [ ] Mutual wave screen auto-navigates to chat after 2s celebration
- [ ] All animations match TSD specs
- [ ] All interactive elements have Semantics labels

---

### Session 3.3 -- Wave and Check-In Cloud Functions - DONE

| Field | Value |
|---|---|
| **Goal** | Implement the Cloud Functions for wave mutual detection, wave expiry, and check-in expiry. |
| **Pre-requisites** | Sessions 0.2, 3.1 complete. **MANUAL:** Install Node.js 20. Run `firebase init functions` in the project root if not already done. |
| **Agent** | `orbit-backend` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/SDD.md Section 5 (Cloud Functions) — specifically 5.1 (Wave Expiry), 5.2 (Check-In Safety-Net Expiry), 5.4 (Wave Mutual Detection), and 5.5 (Notification Dispatch). Read Section 5.14 for the summary table.

Create Cloud Functions in the functions/ directory:

1. Initialize the functions directory if not already done:
   - functions/package.json with firebase-functions v2, firebase-admin, typescript
   - functions/tsconfig.json for TypeScript compilation
   - functions/src/index.ts as the entry point

2. functions/src/waves/on-wave-created.ts (onWaveCreated):
   - Firestore onCreate trigger on waves/{waveId}
   - Read the new wave document
   - Query for reciprocal wave: fromUserId==newWave.toUserId AND toUserId==newWave.fromUserId AND venueId==newWave.venueId AND status=='sent'
   - If reciprocal found: update BOTH waves to status='mutual', mutualAt=serverTimestamp() in a transaction
   - Create notification: type 'wave_mutual' for both users (if mutual), or 'wave_received' for toUser (if not mutual)
   - 256MB, 30s timeout

3. functions/src/waves/on-wave-expiry.ts (onWaveExpiry):
   - Scheduled every 5 minutes
   - Query waves where status=='sent' AND expiresAt <= now()
   - Batch update: status='expired'
   - Log count
   - 256MB, 60s timeout, idempotent

4. functions/src/checkins/on-checkin-expiry.ts (onCheckInExpiry):
   - Scheduled every 30 minutes
   - Query checkIns where status=='active' AND expiresAt <= now() (24-hour safety net)
   - For each: set status='expired', decrement venue activeCheckInCount, clear user activeCheckInId (if matches)
   - Process independently (one failure doesn't block others)
   - 256MB, 120s timeout

5. functions/src/notifications/on-notification-created.ts (onNotificationCreated):
   - Firestore onCreate trigger on notifications/{notificationId}
   - Look up recipient's fcmToken from users collection
   - Send FCM push with title, body, data (payload for deep linking), image
   - Handle stale tokens: if FCM returns registration-token-not-registered, clear fcmToken
   - 256MB, 30s timeout

6. Shared helpers:
   - functions/src/utils/firestore-helpers.ts — batch processing helper, typed document reads
   - functions/src/utils/notification-helpers.ts — create notification document helper

7. Run `cd functions && npm run build` to verify TypeScript compiles.

Do NOT deploy yet — just create and compile the functions.
```

**Expected output:**
- 4 Cloud Functions implemented in TypeScript
- Shared utility helpers
- TypeScript compiles without errors

**Verification checklist:**
- [ ] `npm run build` succeeds in functions/ directory
- [ ] onWaveCreated uses transaction for mutual wave update
- [ ] onWaveExpiry queries sent waves past expiresAt
- [ ] onCheckInExpiry processes each check-in independently
- [ ] onNotificationCreated handles stale FCM tokens
- [ ] All functions use correct trigger types (onCreate vs scheduled)
- [ ] Memory and timeout settings match SDD Section 5.14

---

## Phase 4: Collab and Chat

### Session 4.1 -- Collab System Data and Logic [DONE]

**Status: DONE**

Required updates to existing implementation:
- Add new fields to CollabModel: `origin` (CollabOrigin enum), `inactiveAt`, `expiresAt`, `parentCollabId`
- Add `inactive` to CollabStatus enum
- Add new repository methods: `createSpontaneousCollab(waveId, userIds)`, `transitionToInactive(collabId)`, `getActiveCollabForWave(waveId)`
- Update CollabsListCubit partitioning: `now` (spontaneous active), `planned` (confirmed/active planned), `recent` (inactive), `past` (completed/declined/cancelled)
- Add CollabOrigin enum to `core/enums/`

| Field | Value |
|---|---|
| **Goal** | Implement the collab data model (spontaneous + planned), repository, BLoC, and proposal/confirmation/decline logic. |
| **Pre-requisites** | Session 3.1 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/PRD.md Section 4.6 (Collabs — all business rules, acceptance criteria, edge cases, status transitions). Read Documentation/SDD.md Section 3.6 (collabs collection), 9.1 (Collabs Feature state design). Read Audit Report W7 for missing collab status transition Cloud Function.

Implement collabs bottom-up:

1. lib/core/enums/collab_origin.dart:
   - CollabOrigin enum: spontaneous, planned

2. lib/features/collabs/data/models/collab_model.dart:
   - @freezed CollabModel matching SDD Section 3.6 exactly: id, userIds, proposerId, waveId, where, when, note, format, status, origin (CollabOrigin), proposerName, proposerPhotoUrl, recipientName, recipientPhotoUrl, chatId, lastMessageText, lastMessageAt, confirmedAt, inactiveAt, expiresAt, parentCollabId, createdAt, updatedAt, deletedAt
   - fromFirestore and toMap
   - Helpers: recipientId getter (the userId that is NOT the proposerId), isPending, isConfirmed, isActive, isInactive, isDone, isSpontaneous, isPlanned getters

3. lib/features/collabs/data/models/collab_proposal.dart:
   - @freezed CollabProposal: toUserId, waveId, where, when, format, note, parentCollabId (optional, set when planned from spontaneous)

4. lib/features/collabs/data/repositories/collab_repository.dart:
   - Abstract interface:
     - proposeCollab(proposal, currentUser) -> Future<CollabModel>
     - createSpontaneousCollab(waveId, userIds) -> Future<CollabModel>
     - transitionToInactive(collabId) -> Future<void>
     - getActiveCollabForWave(waveId) -> Future<CollabModel?>
     - confirmCollab(collabId) -> Future<void>
     - declineCollab(collabId) -> Future<void>
     - cancelCollab(collabId) -> Future<void>
     - getCollabsForUser(userId) -> Stream<List<CollabModel>>
     - getCollabById(collabId) -> Future<CollabModel>
     - getActiveCollabBetween(userId1, userId2) -> Future<CollabModel?>

5. lib/features/collabs/data/repositories/collab_repository_impl.dart:
   - @LazySingleton(as: CollabRepository)
   - proposeCollab():
     a. Verify mutual wave exists between users (query waves collection)
     b. Check no existing non-Done collab between this pair (one active per pair rule)
     c. Create collab document: origin='planned', userIds sorted alphabetically, status='pending', chatId=collabId
     d. Set parentCollabId if provided (when planned from a spontaneous collab)
     e. Create notification for recipient: type 'collab_proposed'
   - createSpontaneousCollab(): create collab with origin='spontaneous', status='active', expiresAt=createdAt+2hr (called by Cloud Function, but client needs read support)
   - transitionToInactive(): update status='inactive', inactiveAt=serverTimestamp
   - confirmCollab(): update status='confirmed', confirmedAt=serverTimestamp, create notification type 'collab_confirmed'
   - declineCollab(): update status='declined'
   - getCollabsForUser(): Firestore stream using userIds ARRAY_CONTAINS, partition in BLoC

6. lib/features/collabs/logic/collabs_list_cubit.dart:
   - @injectable CollabsListCubit extends HydratedCubit<CollabsListState>
   - HydratedCubit: Yes (persist collab list for offline-first UX)
   - States: initial, loading, loaded(now, planned, recent, past), error
   - Subscribe to collab stream, partition by origin and status:
     - now: origin == 'spontaneous' AND status == 'active'
     - planned: origin == 'planned' AND status in ['pending', 'confirmed', 'active']
     - recent: status == 'inactive' (any origin)
     - past: status in ['completed', 'declined', 'cancelled']
   - Sort by updatedAt DESC within each group

7. lib/features/collabs/logic/collab_propose_cubit.dart:
   - Manages the proposal form state
   - States: initial, submitting, success(collab), error(message)
   - Pre-fills venue from mutual wave or spontaneous collab context
   - Sets parentCollabId when launched from spontaneous collab

8. lib/features/collabs/logic/collab_detail_cubit.dart:
   - Manages single collab view (incoming request, confirmed detail)
   - States: loading, loaded(collab), confirming, confirmed, declined, error
   - Handles confirm and decline actions

9. Run build_runner, then flutter analyze. Fix all issues.
```

**Expected output:**
- CollabOrigin enum
- CollabModel and CollabProposal freezed models (with spontaneous fields)
- CollabRepository with proposal, spontaneous creation, inactivation, and confirmation logic
- CollabsListCubit (HydratedCubit) for the collabs list (now/planned/recent/past)
- CollabProposeCubit for the proposal form (supports parentCollabId)
- CollabDetailCubit for incoming/detail views

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] CollabModel fields match SDD Section 3.6 exactly (including origin, inactiveAt, expiresAt, parentCollabId)
- [ ] CollabOrigin enum exists in core/enums/
- [ ] proposeCollab verifies mutual wave prerequisite
- [ ] proposeCollab sets parentCollabId when planned from spontaneous collab
- [ ] One active collab per pair enforced
- [ ] userIds are sorted alphabetically
- [ ] CollabsListCubit correctly partitions into now/planned/recent/past
- [ ] HydratedCubit implements fromJson/toJson for offline persistence
- [ ] Notifications created on propose and confirm
- [ ] isSpontaneous and isPlanned helpers work correctly based on origin field
- [ ] createSpontaneousCollab and transitionToInactive methods exist in repository

---

### Session 4.2 -- Collab Screens [DONE]

| Field | Value |
|---|---|
| **Goal** | Implement the Mutual Wave celebration, Plan Something screen, Collab Incoming/Confirmed screens, and Collabs List with spontaneous/planned partitioning. |
| **Pre-requisites** | Session 4.1 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/TSD.md Sections 3.7 (Mutual Wave Screen), 3.8 (Plan Something Screen), 3.9 (Collab Incoming Screen), 3.10 (Collab Confirmed Screen), and 3.12 (Collabs List Screen). Read Documentation/PRD.md Section 4.6 (Collabs — spontaneous and planned flows).

Implement all screens:

1. lib/features/waves/presentation/screens/mutual_wave_screen.dart (UPDATE):
   - Remove the "Propose a Collab" CTA button
   - After 2s celebration animation, auto-navigate to the chat screen for the spontaneous collab
   - The spontaneous collab is created by Cloud Function (onWaveMutualDetection) on mutual wave detection
   - Navigate to `/collabs/:collabId/chat` using the collab ID from the mutual wave event

2. lib/features/collabs/presentation/screens/plan_something_screen.dart (RENAMED from collab_propose):
   - Route: `/collabs/plan/:context` (context can be a waveId or collabId)
   - "Plan Something" header, "Plan something for later" subtitle
   - Partner info card (avatar, name, venue from context)
   - WHERE section: "In person" / "Virtual" toggle buttons, text field
   - WHEN section: date picker + time picker (defaults: today, nearest half hour)
   - NOTE section: optional multiline text field (max 280 chars)
   - "Send Plan ->" BrandGradientButton (Mint gradient, 52dp)
   - Button disabled until Where and When are filled
   - Pre-fill venue from mutual wave or spontaneous collab context
   - Supports both waveId context (from mutual wave) and collabId context (from spontaneous collab chat)
   - Sets parentCollabId when launched from a spontaneous collab
   - BlocConsumer on CollabProposeCubit: success -> navigate to collabs list

3. lib/features/collabs/presentation/screens/collab_incoming_screen.dart:
   - Per TSD Section 3.9 widget tree
   - NOTE: Planned collabs only — spontaneous collabs skip this screen
   - "Plan Request" header, "$name wants to plan something with you" subtitle
   - Partner card with both avatars overlapping, names, venue, "Pending" badge
   - Detail card with vote rows for Where and When:
     - Each shows proposed value + "Works" (Mint) and "Suggest different" vote buttons
   - Note section (read-only)
   - Bottom actions: "Confirm Plan" (Mint gradient) + "I can't make it" (outline)
   - "Confirm Plan" enabled only when all fields are accepted (voted "Works")
   - Loading: Skeletonizer per TSD spec
   - BlocConsumer on CollabDetailCubit: confirmed -> navigate to confirmed screen

4. lib/features/collabs/presentation/screens/collab_confirmed_screen.dart:
   - Per TSD Section 3.10 widget tree
   - NOTE: Planned collabs only — spontaneous collabs go directly to chat
   - Handshake emoji with Rive/flutter_animate celebration (confetti particles)
   - "Plan confirmed!" title
   - "Chat is now unlocked. See you at $time." subtitle
   - Detail summary: Where and When
   - Chat unlock card: "Chat unlocked with $name" + "Open ->" button -> navigates to chat
   - Call card: "Call $name" with phone icon
   - Video card: "Video meet" with video icon
   - Staggered entrance animations per TSD

5. lib/features/collabs/presentation/screens/collabs_list_screen.dart:
   - Per TSD Section 3.12 widget tree
   - "Collabs" header + handshake emoji, "Your connections and plans" subtitle
   - Four sections: Now (spontaneous active, Mint left border), Planned (confirmed/active planned, Coral left border), Recent (inactive, Silver left border), Past (completed/declined/cancelled, Silver, muted)
   - CollabCard per item: avatar, name, venue, date/time, status badge, chat button on active
   - Spontaneous collabs show venue and time remaining instead of where/when
   - "Plan something" inline CTA on Now cards (navigates to Plan Something screen)
   - Empty sections are hidden
   - Empty state: Lucide handshake + "No collabs yet. Wave at someone to start connecting!"
   - Loading: collabs_list_skeleton
   - BlocBuilder on CollabsListCubit with loaded(now, planned, recent, past)

6. lib/features/collabs/presentation/widgets/:
   - collab_card.dart — Per TSD, with left border color by section (Mint/Coral/Silver)
   - collab_status_badge.dart — "Active" (Mint), "Pending" (Coral), "Inactive" (Silver), "Done" (Silver muted)
   - collab_detail_card.dart — Where/When detail card used in confirmed and incoming
   - vote_button.dart — "Works" / "Suggest different" buttons for incoming screen
   - time_remaining_badge.dart — Shows countdown for spontaneous collabs (e.g., "1h 23m left")

7. Update GoRouter in app.dart:
   - Add route `/collabs/plan/:context` for PlanSomethingScreen
   - Keep existing routes, update collab_propose references

8. Run flutter analyze and fix all issues.
```

**Expected output:**
- Mutual wave screen auto-navigates to chat (no manual Collab CTA)
- Plan Something screen (renamed from Collab Propose) with waveId and collabId context support
- Collab Incoming and Confirmed screens (planned collabs only)
- Collabs List with 4-section partitioning (Now/Planned/Recent/Past)
- Supporting widgets including time remaining badge

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] Mutual wave screen auto-navigates to chat after 2s celebration
- [ ] Plan Something screen supports both waveId and collabId context
- [ ] Plan Something sets parentCollabId when launched from spontaneous collab
- [ ] Collab Incoming and Confirmed screens note they are for planned collabs only
- [ ] Collabs list partitions into Now/Planned/Recent/Past correctly
- [ ] Spontaneous collabs display venue and time remaining
- [ ] "Plan something" CTA visible on Now section cards
- [ ] Empty sections hide, empty state shows when no collabs at all
- [ ] All animations match TSD specs
- [ ] Call and Video cards visible on confirmed screen
- [ ] Route `/collabs/plan/:context` registered in GoRouter

---

### Session 4.3 -- Chat System [DONE]

| Field | Value |
|---|---|
| **Goal** | Implement real-time chat with spontaneous collab support: message model, repository, BLoC, chat screen with system messages, read-only mode, and wind-down state. |
| **Pre-requisites** | Session 4.1 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/TSD.md Section 3.11 (Collab Chat Screen — full widget tree, states, loading, empty, animation, accessibility). Read Documentation/SDD.md Section 3.7 (messages collection), 5.6 (onMessageCreated Cloud Function), 9.1 (Chat Feature state design).

Implement chat bottom-up:

1. lib/features/chat/data/models/message_model.dart:
   - @freezed MessageModel matching SDD Section 3.7: id, collabId, senderId, text, type, imageUrl, senderName, senderPhotoUrl, sentAt, readAt, deletedAt
   - type enum values: text, image, system, system_welcome, system_wind_down, system_inactive, system_plan_nudge
   - fromFirestore and toMap

2. lib/features/chat/data/models/chat_session.dart:
   - @freezed ChatSession: collabId, partnerName, partnerPhotoUrl, collabStatus, collabOrigin, collabWhere, collabWhen, expiresAt

3. lib/features/chat/data/repositories/chat_repository.dart:
   - Abstract interface:
     - getMessages(collabId) -> Stream<List<MessageModel>>
     - sendMessage(collabId, text, senderName, senderPhotoUrl) -> Future<MessageModel>
     - markAsRead(messageId) -> Future<void>
     - getUnreadCount(collabId, userId) -> Stream<int>

4. lib/features/chat/data/repositories/chat_repository_impl.dart:
   - @LazySingleton(as: ChatRepository)
   - getMessages(): real-time Firestore stream on messages collection, filter by collabId, exclude deletedAt != null, order by sentAt DESC, limit 50 initially
   - sendMessage(): create message document with sentAt=serverTimestamp, type='text'. The onMessageCreated Cloud Function handles updating collab.lastMessageText and creating the notification.
   - markAsRead(): update readAt on message document
   - Security: verify collab status is 'confirmed' or 'active' before allowing message creation (mirrors security rules). Read access also allowed on 'inactive' and 'completed' (read-only).

5. lib/features/chat/logic/chat_cubit.dart:
   - @injectable ChatCubit extends Cubit<ChatState> (or BLoC per SDD)
   - States: loading, loaded(messages, chatSession, isReadOnly, isWindingDown), sending, error(message)
   - isReadOnly: true when collab status is 'inactive' or 'completed' — input field disabled
   - isWindingDown: true when spontaneous collab is within 10 min of expiresAt — shows wind-down banner
   - On init: fetch chat session data from collab, subscribe to messages stream, start expiry countdown timer for spontaneous collabs
   - On sendMessage: optimistic UI — add message to list immediately with pending indicator, call repository, mark as confirmed on success, show error icon on failure with retry
   - Load more: paginate older messages on scroll to top

6. lib/features/chat/presentation/screens/chat_screen.dart:
   - Per TSD Section 3.11 widget tree exactly
   - AppBar: back button, partner avatar (32px), name, collab status, "Plan" outline button (links to Plan Something screen)
   - Wind-down banner (Amber bg): shown when isWindingDown is true, "Connection winding down -- Plan something for later?"
   - Body: reversed ListView with message bubbles
   - System messages styled by type:
     - system_welcome: Mint bg, welcome text ("You and {name} are both at {venue}. Start chatting!")
     - system_wind_down: Amber bg, expiry warning
     - system_inactive: Silver bg, read-only notice
     - system_plan_nudge: Mint outline, "Plan something for later -->" CTA that navigates to Plan Something screen
   - MessageBubble(theirs): left-aligned, Ink Surface bg, Cloud White text
   - MessageBubble(mine): right-aligned, Coral gradient bg, white text
   - Timestamps in DM Sans 11
   - Input bar: TextField with "Say something..." hint, 24 borderRadius, Ink Surface bg
   - Input bar disabled when isReadOnly (greyed out, no keyboard)
   - Send button: Coral circle, 44px, Lucide send icon, HapticFeedback on press
   - Footer text variants (Space Mono 11):
     - Spontaneous active: "Chat opened by mutual wave"
     - Spontaneous winding down: "Connection winding down"
     - Inactive/completed: "This connection is now read-only"
     - Planned active: "Chat unlocked by Collab . stays open"
   - "Plan something for later" inline CTA button — navigates to `/collabs/plan/:collabId`
   - Loading: chat_skeleton
   - Empty: system message + Lucide message-circle + "Start the conversation!"
   - Animations: sent message slideY, received message slideX, send button scale

7. lib/features/chat/presentation/widgets/:
   - message_bubble.dart — Styled bubble with alignment, colors, timestamp
   - chat_input.dart — Input field with send button, disabled state for read-only
   - system_message_widget.dart — System message with type-specific styling (Mint/Amber/Silver/Mint outline)
   - wind_down_banner.dart — Amber banner with countdown and "Plan something" CTA
   - plan_something_cta.dart — Inline CTA that navigates to Plan Something screen

8. Run build_runner, then flutter analyze. Fix all issues.
```

**Expected output:**
- MessageModel and ChatSession freezed models (with system message subtypes and origin/expiresAt)
- ChatRepository with real-time stream and send logic
- ChatCubit with optimistic message sending, read-only mode, and wind-down state
- Full chat screen with system messages, wind-down banner, contextual footer, and "Plan something" CTA
- Chat-specific widgets including system message variants and wind-down banner

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] Messages stream in real-time via Firestore
- [ ] Optimistic UI: sent messages appear immediately with pending state
- [ ] Failed messages show error icon with retry
- [ ] System messages render with correct styling per type (welcome=Mint, wind_down=Amber, inactive=Silver, plan_nudge=Mint outline)
- [ ] Message bubbles: theirs left-aligned (Ink Surface), mine right-aligned (Coral)
- [ ] Send button has HapticFeedback.lightImpact()
- [ ] Chat read-write when collab status is confirmed/active; read-only when inactive/completed; locked when pending/declined/cancelled
- [ ] Input field disabled and greyed out when isReadOnly is true
- [ ] Wind-down banner visible when spontaneous collab approaches expiry
- [ ] Footer text changes based on collab origin and status
- [ ] "Plan something for later" CTA navigates to Plan Something screen with collabId context

---

### Session 4.4 -- Collab and Message Cloud Functions [DONE]

| Field | Value |
|---|---|
| **Goal** | Implement Cloud Functions for spontaneous collab auto-creation, spontaneous collab lifecycle, message sync, collab reminder, and planned collab status transitions. |
| **Pre-requisites** | Session 3.3 complete (functions/ directory set up). |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/SDD.md Section 5.4 (onWaveCreated/onWaveMutualDetection — updated for spontaneous collab), 5.4b (onSpontaneousCollabLifecycle), 5.6 (onMessageCreated), 5.11 (onCollabReminder), and Audit Report W7 (collab status transitions).

Create and update these Cloud Functions in functions/src/:

1. functions/src/waves/on-wave-created.ts (onWaveCreated / onWaveMutualDetection) — UPDATE:
   - Existing: Firestore onCreate on waves/{waveId}, detects mutual waves, updates both to 'mutual', notifies
   - NEW on mutual detection: also auto-create a spontaneous collab document:
     - origin: 'spontaneous'
     - status: 'active'
     - userIds: [both user IDs, sorted alphabetically]
     - waveId: the mutual wave ID
     - expiresAt: serverTimestamp + 2 hours
     - chatId: same as collab document ID
   - NEW: create a system_welcome message in the collab's chat:
     - collabId: new collab ID
     - senderId: 'system'
     - type: 'system_welcome'
     - text: "You and {name} are both at {venue}. Start chatting!"
   - 256MB, 30s timeout

2. functions/src/collabs/on-spontaneous-collab-lifecycle.ts (onSpontaneousCollabLifecycle) — NEW:
   - Scheduled every 5 minutes (per SDD Section 5.4b)
   - Query spontaneous collabs where origin == 'spontaneous' AND status == 'active'
   - Wind-down: if approaching expiresAt (10 min before) and no system_wind_down message yet:
     - Create system_wind_down message: "Heads up -- this connection will become read-only soon. Plan something for later?"
   - Inactivation: if either user checked out (query checkIns) OR expiresAt passed:
     - Update collab: status = 'inactive', inactiveAt = serverTimestamp
     - Create system_inactive message: "This connection is now read-only. You can still plan something for later."
   - Plan nudge: if active for 30 min and no system_plan_nudge yet:
     - Create system_plan_nudge message: "Enjoying the conversation? Plan something for later -->"
   - Cleanup: query inactive collabs where inactiveAt + 24 hours passed -> update to 'completed'
   - Transaction for status updates, log failures per-collab, continue processing others
   - 256MB, 60s timeout

3. functions/src/messages/on-message-created.ts (onMessageCreated):
   - Firestore onCreate on messages/{messageId}
   - Read the new message
   - Update parent collab: lastMessageText = text (truncated 100 chars), lastMessageAt = sentAt
   - Create notification for the OTHER participant: type 'message_received', payload includes collabId
   - 256MB, 30s timeout

4. functions/src/collabs/on-collab-reminder.ts (onCollabReminder):
   - Scheduled every 5 minutes
   - Query collabs: status=='confirmed' AND when is within next 30-35 minutes
   - For each: check if collab_reminder notification already exists (prevent duplicates)
   - If not: create notification for both participants, type 'collab_reminder'
   - 256MB, 60s timeout

5. functions/src/collabs/on-collab-status-transition.ts (onCollabStatusTransition):
   - Scheduled every 15 minutes
   - NOTE: Handles PLANNED collabs only — spontaneous lifecycle is handled by onSpontaneousCollabLifecycle
   - Query planned collabs where origin == 'planned' AND status == 'confirmed' and scheduled time has passed -> update to 'active'
   - Query planned collabs where origin == 'planned' AND status == 'active' and 24 hours have elapsed since scheduled time -> update to 'completed'
   - Log transition counts
   - 256MB, 60s timeout

6. Update functions/src/index.ts to export all new functions.

7. Run `cd functions && npm run build`.
```

**Expected output:**
- Updated onWaveCreated with spontaneous collab auto-creation and system_welcome message
- New onSpontaneousCollabLifecycle function with wind-down, inactivation, plan nudge, and cleanup
- onMessageCreated, onCollabReminder (unchanged)
- Updated onCollabStatusTransition (planned collabs only)
- Updated index.ts with all exports
- TypeScript compiles without errors

**Verification checklist:**
- [ ] `npm run build` succeeds
- [ ] onWaveCreated auto-creates spontaneous collab with origin='spontaneous', status='active', expiresAt=createdAt+2hr on mutual wave
- [ ] onWaveCreated sends system_welcome message with correct text including user name and venue
- [ ] onSpontaneousCollabLifecycle sends system_wind_down at 10 min before expiry
- [ ] onSpontaneousCollabLifecycle transitions to inactive on check-out or expiry, sends system_inactive
- [ ] onSpontaneousCollabLifecycle sends system_plan_nudge at 30 min mark
- [ ] onSpontaneousCollabLifecycle transitions inactive -> completed after 24 hours
- [ ] onMessageCreated updates collab.lastMessageText (truncated to 100 chars)
- [ ] onCollabReminder queries 30-35 minute window (prevents duplicates)
- [ ] onCollabStatusTransition handles planned collabs only (confirmed->active and active->completed)
- [ ] All functions are exported from index.ts

---

### Session 4.5 -- Call and Video Integration [DONE]

| Field | Value |
|---|---|
| **Goal** | Implement Agora-based voice and video calls between confirmed collab partners. |
| **Pre-requisites** | Sessions 4.1--4.2 complete. **MANUAL:** Create an Agora account at agora.io. Create a project and get the App ID. Store App ID in Firebase Remote Config (key: `agora_app_id`). |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/SDD.md Section 8.4 (Call/Video Integration — architecture, Cloud Function, client flow, constraints). Read Documentation/PRD.md Section 4.7 (Call and Video — business rules, acceptance criteria).

Implement call and video:

1. Add `agora_rtc_engine` to pubspec.yaml dependencies.

2. functions/src/calls/generate-agora-token.ts (generateAgoraToken):
   - HTTP callable Cloud Function
   - Verify caller is authenticated and is a participant of the collab
   - Verify collab status is 'confirmed' or 'active'
   - Generate Agora RTC token with 1-hour TTL, scoped to channel `collab_{collabId}`
   - Return token, channel name, and Agora App ID
   - 256MB, 10s timeout

3. lib/core/services/call_service.dart:
   - @lazySingleton
   - Methods: startCall(collabId, isVideo) -> joins Agora channel, endCall(), toggleMute(), toggleSpeaker(), toggleCamera()
   - Fetches token from generateAgoraToken Cloud Function
   - Manages Agora RtcEngine lifecycle
   - Enforces one call at a time (client-side)

4. lib/features/collabs/presentation/screens/call_screen.dart:
   - Full-screen call UI
   - Voice call: partner name, call duration timer, mute/speaker/end buttons
   - Video call: remote video view, local video preview (small corner), mute/camera/end buttons
   - Incoming call: full-screen with accept (Mint) and decline (Coral) buttons
   - End call button: Coral circle

5. Wire call/video to Collab Confirmed screen and Collabs list (active collabs only).
   - "Call $name" and "Video meet" cards trigger call_service
   - Only available on confirmed/active collabs (hidden/disabled on pending/done)

6. Run build_runner, flutter analyze. Fix all issues.
```

**Expected output:**
- generateAgoraToken Cloud Function
- CallService wrapping Agora SDK
- Call and video screens with mute/speaker/camera/end controls
- Integration with collab screens

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] `npm run build` succeeds in functions/
- [ ] Token generation verifies collab participant and status
- [ ] Only one call at a time enforced client-side
- [ ] Call/video only available on confirmed/active collabs
- [ ] End call properly cleans up Agora resources

---

## Phase 5: Events

### Session 5.1 -- Event System [DONE]

| Field | Value |
|---|---|
| **Goal** | Implement event creation, event model, repository, join flow, and event screens. |
| **Pre-requisites** | Sessions 2.1--2.4 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/PRD.md Section 4.5 (Events — all business rules, acceptance criteria, edge cases). Read Documentation/SDD.md Section 3.8 (events collection), 5.3 (Event Expiry function), 5.12 (Event Starting Soon function). Read Documentation/TSD.md Section 3.4 (Event Create Sheet widget tree).

Implement events bottom-up:

1. lib/features/events/data/models/event_model.dart:
   - @freezed EventModel matching SDD Section 3.8: id, creatorId, venueId, name, description, vibe, radius, visibility, status, attendeeCount, attendeeIds, creatorName, creatorPhotoUrl, venueName, venueLocation, startsAt, expiresAt, createdAt, deletedAt
   - fromFirestore and toMap

2. lib/features/events/data/models/event_create_params.dart:
   - @freezed: name, vibe, durationMinutes, venueId (nullable), radius, visibility, description

3. lib/features/events/data/repositories/event_repository.dart:
   - Abstract interface:
     - createEvent(params, currentUser) -> Future<EventModel>
     - joinEvent(eventId, userId) -> Future<void>
     - leaveEvent(eventId, userId) -> Future<void>
     - getActiveEvents() -> Stream<List<EventModel>>
     - getEventsAtVenue(venueId) -> Stream<List<EventModel>>
     - getEventById(eventId) -> Future<EventModel>
     - getEventsByCreator(userId) -> Future<List<EventModel>>

4. lib/features/events/data/repositories/event_repository_impl.dart:
   - @LazySingleton(as: EventRepository)
   - createEvent(): create document with status='active', startsAt=now (or specified time per audit W8 — default to now), expiresAt=startsAt + duration, attendeeIds=[creatorId], attendeeCount=1
   - joinEvent(): FieldValue.arrayUnion for attendeeIds (max 50), increment attendeeCount, proximity-gated
   - leaveEvent(): FieldValue.arrayRemove, decrement attendeeCount

5. lib/features/events/logic/event_create_cubit.dart:
   - States: initial (form with defaults), submitting, success(event), error
   - Defaults: 1h duration, Social vibe, Public visibility, at venue (if checked in)
   - Validates: name required (max 32 chars), vibe required

6. lib/features/events/presentation/sheets/event_create_sheet.dart:
   - Per TSD Section 3.4 widget tree exactly
   - DraggableScrollableSheet (maxChild: 0.92)
   - Fields: event name, vibe selector (Wrap of VibeChips), duration chips (30m/1h/2h/4h), at-venue toggle, radius slider (if not at venue), visibility toggle (Public/Link only)
   - "Create Event ->" BrandGradientButton
   - Form validation with Coral shake on invalid fields
   - BlocConsumer: success -> dismiss sheet, show success SnackBar

7. Wire event create sheet to the FAB on Discover screen.

8. Wire event pins to Discover map (EventPin with pink badge, distinct from VenuePin).

9. Wire event join flow: tapping an event pin or "Join this event" on venue preview sheet -> proximity check -> join.

10. functions/src/events/on-event-expiry.ts (onEventExpiry):
    - Scheduled every 15 minutes
    - Query events: status=='active' AND expiresAt <= now()
    - Batch update: status='expired'
    - 256MB, 60s timeout

11. functions/src/events/on-event-reminder.ts (onEventReminder):
    - Scheduled every 5 minutes
    - Query events: status=='active' AND startsAt within next 15-20 minutes
    - Check for existing event_starting_soon notification (prevent duplicates)
    - Create notification for each attendee
    - 256MB, 60s timeout

12. Run build_runner, flutter analyze, npm run build. Fix all issues.
```

**Expected output:**
- EventModel and EventCreateParams freezed models
- EventRepository with create, join, leave logic
- EventCreateCubit for the creation form
- Event create sheet with full form
- Event pins on Discover map
- Event join flow with proximity gating
- 2 Cloud Functions (event expiry, event reminder)

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] `npm run build` succeeds
- [ ] Event name max 32 chars (per PRD, aligned in audit C6)
- [ ] Event defaults: 1h, Social, Public, at venue
- [ ] attendeeIds uses arrayUnion/arrayRemove (conflict-safe)
- [ ] Max 50 attendees enforced
- [ ] Event join is proximity-gated
- [ ] Event pins show as pink badges on map, distinct from venue pins
- [ ] Event expiry Cloud Function runs every 15 minutes

---

## Phase 6: Profile and Settings

### Session 6.1 -- Profile and Edit Profile Screens [DONE]

| Field | Value |
|---|---|
| **Goal** | Implement the Profile screen, Edit Profile screen with banner picker, photo upload, name editing, and vibe selection. |
| **Pre-requisites** | Sessions 0.3--0.5, 1.1 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/TSD.md Sections 3.13 (Profile Screen) and 3.14 (Edit Profile Screen) — full widget trees, states, loading, empty, animation, accessibility. Read Documentation/PRD.md Section 4.8 (Profile — business rules, acceptance criteria). Read Documentation/SDD.md Section 3.2 (users collection) and 5.7 (onUserProfileUpdated denormalization function).

Implement bottom-up:

1. lib/features/profile/data/models/user_profile.dart:
   - @freezed UserProfile (can reuse/extend UserModel from Session 1.1 or create a presentation-specific model): uid, firstName, photoUrl, bannerUrl, bio, vibes, privacyFilter, phoneNumber, isOnboarded, activeCheckInId, createdAt

2. lib/features/profile/data/repositories/profile_repository.dart + impl:
   - getProfile(uid) -> Future<UserProfile>
   - updateProfile(uid, changes) -> Future<void>
   - uploadProfilePhoto(uid, File) -> Future<String> (returns URL)
   - uploadBannerPhoto(uid, File) -> Future<String> (returns URL)
   - deleteAccount(uid) -> Future<void> (calls onAccountDeletion Cloud Function)

3. lib/features/profile/logic/profile_cubit.dart:
   - HydratedCubit for offline persistence
   - States: loading, loaded(profile), error
   - Loads current user profile on init

4. lib/features/profile/logic/edit_profile_cubit.dart:
   - States: initial(profile), saving, saved, error
   - Tracks changes: firstName, photoFile, bannerUrl, selectedVibes
   - Methods: setName, setPhoto, setBanner, toggleVibe, saveChanges
   - saveChanges: uploads new photo if changed (Cloud Storage users/{uid}/profile/), updates Firestore document, triggers denormalization via onUserProfileUpdated Cloud Function

5. lib/features/profile/presentation/screens/profile_screen.dart:
   - Per TSD Section 3.13 widget tree exactly
   - SliverAppBar with banner (CachedNetworkImage), "Edit banner" overlay button
   - Profile avatar overlapping banner bottom edge (64px, 3px white border, edit badge)
   - First name in Syne Bold 24
   - Vibe chips in a Wrap (up to 4)
   - PREFERENCES section: Notifications, Privacy, Blocked users tiles with Lucide icons
   - ACCOUNT section: "Log out" (Coral text)
   - Loading: profile_skeleton
   - Animation specs from TSD

6. lib/features/profile/presentation/screens/edit_profile_screen.dart:
   - Per TSD Section 3.14 widget tree
   - Cancel (left), "Edit Profile" title, Save (right, enabled if changes)
   - Photo section: avatar + "Change profile photo" link
   - BANNER section: 3x2 GridView of 6 gradient presets + "Upload my own photo"
   - FIRST NAME: TextField (pre-filled, 1-20 chars)
   - YOUR VIBES: VibePicker with all 10 vibes, max 4 selectable
   - "Save changes" BrandGradientButton
   - Unsaved changes: confirmation dialog on Cancel

7. lib/features/profile/presentation/widgets/:
   - profile_banner.dart — CachedNetworkImage banner with gradient overlay
   - profile_avatar.dart — Large avatar with edit badge
   - vibe_chips_row.dart — Wrap of VibeChip widgets
   - preferences_section.dart — List of preference tiles
   - banner_picker_grid.dart — GridView of gradient presets + upload option

8. Run build_runner, flutter analyze. Fix all issues.
```

**Expected output:**
- Profile data layer (model, repository)
- ProfileCubit (HydratedCubit) and EditProfileCubit
- Profile screen and Edit Profile screen
- Banner picker grid with gradient presets
- Profile-specific widgets

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] Profile photo uploads to Cloud Storage at correct path
- [ ] Name validation enforces 1-20 character limit
- [ ] Max 4 vibes enforced with toast on overflow
- [ ] Banner picker shows 6 gradient presets + upload option
- [ ] Cancel with unsaved changes shows confirmation dialog
- [ ] Profile data persists offline via HydratedCubit
- [ ] Log out button signs out and redirects to auth screen

---

### Session 6.2 -- Privacy, Notification Settings, and Block/Report [DONE]

| Field | Value |
|---|---|
| **Goal** | Implement privacy settings, notification settings, block/report flow, and blocked users screen. |
| **Pre-requisites** | Session 6.1 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/TSD.md Sections 3.15 (Notification Settings), 3.16 (Privacy Settings). Read Documentation/PRD.md Sections 4.9 (Notifications) and 4.10 (Privacy). Read Documentation/SDD.md Sections 3.10 (reports), 3.11 (blockedUsers subcollection), 5.13 (onUserBlocked function), 5.9 (onAccountDeletion).

Implement all settings features:

1. Privacy feature (lib/features/privacy/):
   - PrivacyCubit (HydratedCubit): loaded(settings), saving, error
   - Privacy settings: waveFilter mode (everyone / vibeMatchOnly), allowed vibes list
   - Saves to user document privacyFilter field
   - privacy_screen.dart per TSD Section 3.16: radio options for "Everyone" / "Vibe match only", vibe chip grid (appears when vibe match selected via AnimatedSwitcher)

2. Notification settings feature (lib/features/notifications/):
   - NotificationSettingsCubit (HydratedCubit): loaded(settings), saving, error
   - Settings model: masterToggle + 7 per-type booleans (waveReceived, waveMutual, collabProposed, collabConfirmed, collabReminder, messageReceived, eventStartingSoon)
   - Optimistic toggle: switch flips immediately, saves in background, reverts on failure
   - notification_settings_screen.dart per TSD Section 3.15: master toggle card (Coral gradient), grouped toggle rows
   - Master toggle off: all sub-toggles dim but retain positions; back on: restore previous

3. Block/Report flow:
   - lib/features/privacy/data/repositories/block_repository.dart + impl:
     - blockUser(blockedUserId) -> creates document in users/{uid}/blockedUsers/{blockedUserId}
     - unblockUser(blockedUserId) -> deletes the document
     - getBlockedUsers() -> Stream<List<BlockedUser>>
     - reportUser(reportedUserId, category, description) -> creates report document
   - Report auto-blocks: submitting a report calls blockUser automatically
   - Block triggers onUserBlocked Cloud Function (already created in 3.3 or create now):
     - Expire all waves between blocker and blocked
     - Cancel pending collabs between them

4. Blocked Users screen (lib/features/privacy/presentation/screens/blocked_users_screen.dart):
   - Route: /profile/blocked
   - List of blocked users with UserRow + "Unblock" button
   - Empty state: "You haven't blocked anyone."
   - Confirmation dialog on unblock

5. Block/Report context menu:
   - Long-press on any UserRow (venue detail, waves list) shows bottom sheet:
     - "Report" option with category selector (inappropriate_behavior, harassment, spam_fake, other)
     - "Block" option with confirmation
   - Add this as a shared widget usable across features

6. Account deletion:
   - Add "Delete account" to profile screen (below "Log out", with DangerButton styling)
   - Confirmation flow: dialog warning -> re-authentication (phone + OTP) -> calls onAccountDeletion Cloud Function -> signs out
   - Create the Cloud Function if not yet implemented:
     functions/src/users/on-account-deletion.ts per SDD Section 5.9

7. Run build_runner, flutter analyze, npm run build. Fix all issues.
```

**Expected output:**
- Privacy settings with wave filter (everyone / vibe match)
- Notification settings with master toggle and 7 per-type toggles
- Block and report repositories and UI
- Blocked users management screen
- Block/report context menu (shared widget)
- Account deletion flow

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] Privacy filter saves to user.privacyFilter field
- [ ] Master notification toggle dims all sub-toggles
- [ ] Sub-toggle positions are preserved when master is toggled off and on
- [ ] Blocking creates document in blockedUsers subcollection
- [ ] Report auto-blocks the reported user
- [ ] Blocked users screen lists blocked users with unblock option
- [ ] Account deletion requires re-authentication
- [ ] onUserBlocked expires waves and cancels collabs between blocker and blocked

---

## Phase 7: Notifications

### Session 7.1 -- FCM Setup and Notification Routing [DONE]

| Field | Value |
|---|---|
| **Goal** | Implement FCM foreground/background handlers, notification service, and in-app routing from notification taps. |
| **Pre-requisites** | Sessions 0.2, 0.4 complete. **MANUAL:** Upload APNs authentication key to Firebase Console (for iOS push notifications). |
| **Agent** | `orbit-backend` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/SDD.md Section 8.3 (Firebase Cloud Messaging — push notification types table, client setup, notification channels). Read Documentation/PRD.md Section 4.9 (Notifications — all 7 types, badge counts). Read Documentation/TSD.md Section 4.3 (Deep Linking).

Implement push notifications:

1. lib/core/services/notification_service.dart:
   - @lazySingleton
   - Initialize FCM: request permission (iOS), get token, listen for token refresh
   - Save FCM token to user document (users/{uid}.fcmToken)
   - Update token on refresh
   - Methods:
     - initialize() — called in main.dart after auth
     - handleForegroundMessage(RemoteMessage) — show in-app notification banner (not OS notification)
     - handleBackgroundMessage(RemoteMessage) — process silently
     - handleNotificationTap(RemoteMessage) — deep link via GoRouter
     - getToken() -> String?

2. Foreground message handling:
   - Show a top-of-screen banner (OverlayEntry or SnackBar) with notification title and body
   - Banner has gradient background (Violet -> Coral)
   - Tap banner: navigate to relevant screen via deep link
   - Auto-dismiss after 4 seconds
   - Do NOT show foreground notification if user is already on the target screen

3. Background/terminated message handling:
   - FirebaseMessaging.onBackgroundMessage handler
   - On notification tap: extract deep link from message data payload, navigate via GoRouter

4. Deep link routing from notification payload:
   - wave_received -> /waves
   - wave_mutual -> /waves
   - collab_proposed -> /collabs
   - collab_confirmed -> /collabs/{collabId}/chat
   - collab_reminder -> /collabs/{collabId}
   - message_received -> /collabs/{collabId}/chat
   - event_nearby -> /discover/event/{eventId}
   - event_starting_soon -> /discover/event/{eventId}

5. Android notification channels:
   - Create channels: waves, collabs, chat, events (per SDD Section 8.3)
   - Each channel has appropriate importance level and sound

6. Badge counts:
   - Waves tab badge: count of unread incoming waves (status='sent', toUserId=currentUser)
   - Collabs tab badge: count of pending collab requests (status='pending', proposerId != currentUser)
   - Update badges via real-time Firestore queries in the AppShell
   - Wire badge counts to the BottomNavigationBar items from Session 0.4

7. Update main.dart to call notificationService.initialize() after successful authentication.

8. Run flutter analyze and fix all issues.
```

**Expected output:**
- NotificationService with FCM initialization, foreground/background handling
- In-app notification banner for foreground messages
- Deep link routing for all 8 notification types
- Android notification channels
- Tab badge counts wired to bottom navigation

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] FCM token saves to user document on login
- [ ] Token refreshes update user document
- [ ] Foreground messages show in-app banner (not OS notification)
- [ ] Notification tap navigates to correct screen for all 8 types
- [ ] Android notification channels are created
- [ ] Waves tab badge shows unread wave count
- [ ] Collabs tab badge shows pending request count

---

### Session 7.2 -- Remaining Cloud Functions - DONE

| Field | Value |
|---|---|
| **Goal** | Implement any remaining Cloud Functions: user profile denormalization, venue refresh, hard delete cleanup, and user block. |
| **Pre-requisites** | Session 3.3 complete (functions/ directory). |
| **Agent** | `orbit-backend` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/SDD.md Sections 5.7 (onUserProfileUpdated), 5.8 (onVenueRefresh), 5.9 (onAccountDeletion), 5.10 (onHardDeleteCleanup), 5.13 (onUserBlocked). Check which functions were already created in Sessions 3.3, 4.4, and 6.2, then create any remaining ones.

Create these Cloud Functions if not already implemented:

1. functions/src/users/on-user-profile-updated.ts (onUserProfileUpdated):
   - Firestore onUpdate on users/{uid}
   - Compare old/new: check if firstName or photoUrl changed
   - If changed: batch update denormalized fields across active checkIns, waves, and collabs
   - Process in batches of 500
   - 512MB, 120s timeout

2. functions/src/venues/on-venue-refresh.ts (onVenueRefresh):
   - Scheduled daily at 03:00 UTC
   - Query venues where lastRefreshedAt < 7 days ago
   - For each: call Google Places API, update venue data
   - Batch process 50 at a time (API rate limits)
   - 512MB, 300s timeout

3. functions/src/cleanup/on-hard-delete-cleanup.ts (onHardDeleteCleanup):
   - Scheduled daily at 04:00 UTC
   - Hard delete documents with deletedAt < 30 days ago (users, waves)
   - Hard delete checkIns with expiry > 90 days ago
   - Hard delete notifications older than 90 days
   - Batch delete 500 at a time
   - 512MB, 300s timeout

4. functions/src/users/on-user-blocked.ts (onUserBlocked) — if not already created:
   - Firestore onCreate on users/{uid}/blockedUsers/{blockedUserId}
   - Expire all active waves between the two users
   - Cancel pending collabs between them
   - 256MB, 30s timeout

5. functions/src/users/on-account-deletion.ts (onAccountDeletion) — if not already created:
   - HTTP callable
   - Verify caller is account owner
   - Soft-delete user, expire check-ins, expire waves, cancel collabs
   - Delete photos from Cloud Storage
   - Revoke FCM token
   - Schedule auth account deletion (30-day grace period)
   - 512MB, 300s timeout

6. Update functions/src/index.ts to export ALL functions (verify complete list matches SDD Section 5.14 — should be 13 functions total).

7. Run `cd functions && npm run build`.
```

**Expected output:**
- All 13 Cloud Functions implemented
- Complete index.ts exports
- TypeScript compiles without errors

**Verification checklist:**
- [ ] `npm run build` succeeds
- [ ] All 13 functions from SDD Section 5.14 are implemented and exported
- [ ] onUserProfileUpdated batches updates (500 per batch)
- [ ] onVenueRefresh respects Google Places API rate limits (50 per batch)
- [ ] onHardDeleteCleanup uses correct retention periods (30 days users, 90 days checkIns)
- [ ] onAccountDeletion is idempotent (re-invocation completes remaining steps)

---

## Phase 8: Polish and QA

### Session 8.1 -- UI Polish Pass - DONE

| Field | Value |
|---|---|
| **Goal** | Review and polish every screen for loading states, empty states, error states, animations, haptics, spacing, touch targets, and dark mode. |
| **Pre-requisites** | Sessions 0.5, 1.2, 2.2--2.4, 3.2, 4.2--4.3, 5.1, 6.1--6.2, 7.1 complete. |
| **Agent** | `general-purpose` (mobile-designer) |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/TSD.md Section 3 (ALL screen specifications) for animation specs, loading states, empty states, touch targets, and accessibility. Read .claude/agents/mobile-designer.md for the Shadcn-Meta UI standard checklist.

Perform a UI polish pass across EVERY screen in the app. For each screen, verify and fix:

1. **Loading states**: Every screen uses Skeletonizer with the correct skeleton layout from lib/shared/widgets/skeleton_layouts/. No raw CircularProgressIndicator on any main screen.

2. **Empty states**: Every list screen has an empty state with Lucide icon (48px, Silver) + descriptive message + optional CTA. Messages must match the TSD specs exactly. No blank screens anywhere.

3. **Error states**: Every screen with data loading has error handling via BlocConsumer that shows an ErrorSnackbar (Coral background) with retry action. No raw exception text in UI.

4. **Animations**: Apply flutter_animate to all loaded state transitions:
   - Lists: staggered fadeIn + slideY or slideX per TSD screen specs
   - Cards: fadeIn(300ms) on entrance
   - Buttons: scale(0.96) on press
   - Success states: Mint glow pulse
   - Error states: Coral shake (3 cycles, 6px)
   - Verify animation durations and delays match TSD exactly

5. **Haptics**: HapticFeedback.lightImpact() on all primary action buttons (check-in, wave, send message, confirm collab, create event). Verify per brand guidelines.

6. **Spacing**: All spacing uses Gap() (never SizedBox for margins). All spacing values are multiples of 4px per brand guidelines. Screen edge margins are 16px.

7. **Touch targets**: All interactive elements are >= 44dp (iOS) / 48dp (Android). Verify buttons, chips, toggle rows, avatar taps, back buttons, close buttons.

8. **Dark mode**: Verify all screens render correctly in dark mode. All colors use semantic tokens (theme.colorScheme.*). No hardcoded hex values. Ink background, Cloud White text, Silver secondary text.

9. **Typography**: Verify correct font usage across all screens:
   - Screen titles: Syne Bold 24-28
   - Section headers: Space Mono 11, uppercase, Silver
   - Body text: DM Sans 14-16
   - Metadata/timestamps: DM Sans 11-13, Silver
   - Buttons: DM Sans SemiBold 14

10. **Images**: All network images use CachedNetworkImage with placeholder (Skeleton.leaf) and errorWidget (Lucide user icon for avatars, grey container for others).

11. **Accessibility**: Every interactive element has Semantics labels per TSD screen specs. Verify all screens listed in TSD Section 3.

Use the MCP Flutter Inspector to take screenshots before and after changes. Save notable screenshots to .claude/sense/screenshots/.

Run flutter analyze after all changes. Fix all issues.
```

**Expected output:**
- Every screen polished with correct loading/empty/error states
- Animations applied per TSD specs
- Haptics on all primary actions
- Consistent spacing, touch targets, and typography
- Dark mode verified on all screens

**Verification checklist:**
- [ ] `flutter analyze` passes
- [ ] No screen uses raw CircularProgressIndicator
- [ ] No screen has a blank empty state
- [ ] No screen shows raw exception text on error
- [ ] All primary buttons have HapticFeedback
- [ ] All spacing uses Gap (search for SizedBox(height: and SizedBox(width: — none should exist for spacing)
- [ ] All touch targets >= 44dp
- [ ] All images use CachedNetworkImage with placeholder and errorWidget
- [ ] All interactive elements have Semantics labels

---

### Session 8.2 -- Full Audit - DONE

| Field | Value |
|---|---|
| **Goal** | Run a complete audit: static analysis, architecture compliance, security rules review, performance check, and test coverage gaps. |
| **Pre-requisites** | Session 8.1 complete. |
| **Agent** | `orbit-auditor` |
| **Complexity** | Complex |

**Prompt:**

```
Read Documentation/AUDIT_REPORT.md for the audit template and previously identified issues. Read .claude/agents/quality-assurant.md for the complete audit checklist.

Perform a FULL audit of the Roam codebase:

1. **Static Analysis**:
   - Run `flutter analyze` — report all issues
   - Check for any remaining print() calls (should use AppLogger)
   - Check for any raw setState usage (should use BLoC/Cubit)
   - Check for any Riverpod or equatable imports (should not exist)

2. **Architecture Compliance**:
   - Verify feature-first structure: every feature has data/ + logic/ + presentation/
   - Verify no cross-feature imports (features should not import from other features)
   - Verify core/ does not import from features/
   - Verify shared/ does not import from features/
   - Verify all repositories have abstract interfaces + implementations
   - Verify all BLoCs/Cubits use Freezed sealed classes for states
   - Verify DI: all repositories @LazySingleton, all BLoCs/Cubits @injectable

3. **Security Rules Review**:
   - Read firebase/firestore.rules
   - Verify all 9 collections + blockedUsers subcollection have rules
   - Verify no allow write: if true or allow read: if true (except where documented)
   - Verify user can only create/update their own data
   - Verify wave self-send prevention
   - Verify collab participant validation
   - Verify message access gated on collab confirmed/active status
   - Verify soft delete enforcement (no allow delete from client)
   - Check for any security gaps not covered by existing rules

4. **UI Standards (Shadcn-Meta)**:
   - Scan all presentation/ files for:
     - CircularProgressIndicator (should be Skeletonizer)
     - Image.network (should be CachedNetworkImage)
     - SizedBox for spacing (should be Gap)
     - Blank screens / missing empty states
     - Missing error handling in BlocConsumer/BlocBuilder

5. **Data Model Compliance**:
   - Compare every Firestore model in code against SDD collection schemas
   - Verify field names, types, and constraints match
   - Verify all composite indexes are defined in firestore.indexes.json

6. **Performance**:
   - Check for unbounded Firestore queries (missing limit())
   - Check for unnecessary real-time streams (should some be one-time reads per SDD Section 7.1?)
   - Check for missing optimistic UI where specified
   - Verify map pin clustering is implemented

7. **Test Coverage**:
   - Identify all untested BLoCs/Cubits
   - Identify all untested repositories
   - List critical paths without integration tests

8. Output the audit in the format from quality-assurant.md:
   - Summary (Green/Yellow/Red)
   - Critical Issues (with file:line and fix)
   - Warnings
   - Suggestions
   - Passed Checks
   - Metrics

Save the audit report to Documentation/V1_AUDIT.md.
```

**Expected output:**
- Complete audit report saved to Documentation/V1_AUDIT.md
- All critical issues identified with file paths and fixes
- Architecture compliance verified
- Security rules reviewed
- UI standards checked
- Performance issues flagged

**Verification checklist:**
- [ ] Audit report is comprehensive and covers all 7 areas
- [ ] Every issue has a specific file path and actionable fix
- [ ] No false "looks fine" assessments (auditor checked each item)
- [ ] Security rules gaps are identified (if any)
- [ ] Missing test coverage is cataloged

---

### Session 8.3 -- Unit Tests for Core BLoCs -- DONE

| Field | Value |
|---|---|
| **Goal** | Write unit tests for the 5 most critical BLoCs/Cubits: AuthCubit, DiscoverBloc, WavesBloc, CollabsListCubit, ChatCubit. |
| **Pre-requisites** | Session 8.2 complete (audit identifies gaps). |
| **Agent** | `orbit-auditor` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/TSD.md Section 12 (Testing Strategy). Read .claude/agents/quality-assurant.md references for testing patterns.

Write unit tests for the 5 core BLoCs/Cubits. Use bloc_test and mocktail for mocking repositories.

1. test/features/onboarding/logic/auth_cubit_test.dart:
   - Test: initial state is unauthenticated
   - Test: sendVerificationCode emits codeSent state
   - Test: verifyOtp with valid code emits authenticated state
   - Test: verifyOtp with invalid code emits error state
   - Test: signOut emits unauthenticated state
   - Test: HydratedCubit restores authenticated state from storage
   - Mock: AuthService, AuthRepository

2. test/features/discover/logic/discover_bloc_test.dart:
   - Test: initial state has empty venues and events
   - Test: started event loads nearby venues
   - Test: mapMoved event fetches venues in new bounds
   - Test: searchQueryChanged debounces and calls autocomplete
   - Test: error from repository emits error state
   - Mock: VenueRepository, LocationService

3. test/features/waves/logic/waves_bloc_test.dart:
   - Test: started event subscribes to wave streams
   - Test: waveSent creates wave and adds to sent list (optimistic)
   - Test: waveSent with blocked user emits error
   - Test: waveDismissed removes wave from list (optimistic)
   - Test: mutual wave detection updates wave status
   - Mock: WaveRepository, AuthService

4. test/features/collabs/logic/collabs_list_cubit_test.dart:
   - Test: loaded state partitions collabs into pending/active/past
   - Test: pending collabs have status 'pending'
   - Test: active collabs include 'confirmed' and 'active' statuses
   - Test: past collabs include 'completed', 'declined', 'cancelled'
   - Test: HydratedCubit restores collabs from storage
   - Mock: CollabRepository

5. test/features/chat/logic/chat_cubit_test.dart:
   - Test: loading state emitted on init
   - Test: loaded state contains messages from stream
   - Test: sendMessage adds message optimistically
   - Test: sendMessage failure marks message with error
   - Test: loadMore paginates older messages
   - Mock: ChatRepository, CollabRepository

For EACH test file:
- Set up mocks with mocktail's Mock class
- Use blocTest() for BLoC tests
- Verify state emissions match expected sequence
- Test error paths, not just happy paths
- Test edge cases (empty lists, null values)

Run `flutter test` and verify all tests pass.
```

**Expected output:**
- 5 test files covering core BLoCs/Cubits
- Happy path and error path coverage for each
- All tests pass

**Verification checklist:**
- [ ] `flutter test` passes with 0 failures
- [ ] Each test file has at least 5 test cases
- [ ] Error paths are tested (not just happy paths)
- [ ] Mocks use mocktail (not mockito)
- [ ] BLoC tests use blocTest() from bloc_test package
- [ ] Optimistic UI patterns are tested (send + rollback)

---

### Session 8.4 -- Integration Tests - DONE

| Field | Value |
|---|---|
| **Goal** | Write integration tests for the 3 core user flows: onboarding, check-in + wave, and collab + chat. |
| **Pre-requisites** | Session 8.3 complete. |
| **Agent** | `orbit-auditor` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/TSD.md Section 12 (Testing Strategy — integration test flows). Read the PRD user flows in Section 5 for the critical paths.

Write integration tests for 3 core flows in integration_test/flows/:

1. integration_test/flows/onboarding_flow_test.dart:
   - Launch app
   - Verify auth screen shows with phone input
   - Enter test phone number
   - Enter test OTP code
   - Verify navigation to name + photo screen
   - Enter name, skip photo
   - Verify navigation to vibe selection
   - Select 2 vibes
   - Verify navigation to permissions screen
   - Grant location permission (mocked)
   - Verify navigation to Discover screen
   - Verify bottom navigation is visible with 4 tabs

2. integration_test/flows/check_in_wave_flow_test.dart:
   - Start from Discover screen (authenticated)
   - Tap a venue pin
   - Verify venue preview sheet appears
   - Tap "Check in here"
   - Verify navigation to venue detail
   - Verify vibe picker is visible
   - Select a vibe
   - Verify user appears in people list
   - Tap Wave button on another user
   - Verify navigation to wave sent screen
   - Verify "Wave sent to $name!" text

3. integration_test/flows/collab_flow_test.dart:
   - Start from Waves tab (with a mutual wave)
   - Tap mutual wave card
   - Verify mutual wave celebration screen
   - Wait for auto-navigation to chat (2s)
   - Verify chat screen opens with system_welcome message
   - Navigate to chat, tap "Plan something for later"
   - Fill in Where and When
   - Tap "Send Collab"
   - Verify planned collab appears in Collabs list

Use Flutter's integration_test framework. Mock Firebase services where needed. Use pumpAndSettle() for animations.

Run `flutter test integration_test/` (note: these may need a running emulator/device).
```

**Expected output:**
- 3 integration test files covering critical user flows
- Tests use Flutter's integration_test framework
- Firebase services are mocked appropriately

**Verification checklist:**
- [ ] Test files exist at the correct paths
- [ ] Each test covers the full flow from start to completion
- [ ] Firebase services are properly mocked
- [ ] Tests handle async operations and animations (pumpAndSettle)
- [ ] Tests verify both navigation and data state

---

### Session 8.5 -- Bug Fixes from Audit - DONE

| Field | Value |
|---|---|
| **Goal** | Fix all critical issues and warnings from the Session 8.2 audit. |
| **Pre-requisites** | Session 8.2 complete. Read Documentation/V1_AUDIT.md for the issue list. |
| **Agent** | `orbit-backend` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/V1_AUDIT.md — the full audit report from Session 8.2.

Fix ALL critical issues identified in the audit. For each issue:
1. Read the file at the specified path
2. Apply the recommended fix
3. Verify the fix resolves the issue

Then fix as many warnings as possible.

After all fixes:
1. Run `dart run build_runner build --delete-conflicting-outputs`
2. Run `flutter analyze` — must be zero issues
3. Run `flutter test` — all tests must pass
4. Run `cd functions && npm run build` — must succeed

Update Documentation/V1_AUDIT.md to mark each fixed issue with status FIXED.
```

**Expected output:**
- All critical issues from audit resolved
- As many warnings as possible fixed
- Audit report updated with fix status
- All analysis, tests, and builds pass

**Verification checklist:**
- [ ] `flutter analyze` shows 0 issues
- [ ] `flutter test` passes
- [ ] `npm run build` succeeds
- [ ] All critical issues in V1_AUDIT.md marked FIXED
- [ ] No regressions introduced by fixes

---

## Phase 9: Pre-Launch

### Session 9.1 -- Production Firebase and Environment Config - DONE

| Field | Value |
|---|---|
| **Goal** | Set up staging and production Firebase environments with proper configuration. |
| **Pre-requisites** | **MANUAL:** Create two Firebase projects: `roam-staging` and `roam-prod` in Firebase Console. Enable all services (Auth, Firestore, Storage, FCM, App Check) in both. Register iOS and Android apps. Download config files for each environment. |
| **Agent** | `orbit-backend` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/SDD.md Section 14 (Infrastructure & Deployment). Read Documentation/TSD.md Section 13 (CI/CD Pipeline).

Set up multi-environment Firebase configuration:

1. Create environment-specific Firebase config:
   - lib/config/env_config.dart — enum Environment { dev, staging, prod }, with Firebase options for each
   - Use --dart-define=ENV=dev|staging|prod to switch environments at build time
   - Default to dev if not specified

2. Create flavor/build configuration:
   - android/app/build.gradle: productFlavors for dev, staging, prod (different applicationId suffixes)
   - iOS: create separate build configurations (Debug-dev, Debug-staging, Release-prod) with different bundle IDs

3. Deploy Firestore rules and indexes to staging:
   - Create a deploy script: scripts/deploy_firebase.sh
   - Deploys firestore.rules, firestore.indexes.json, and storage.rules
   - Takes environment parameter (staging/prod)

4. Deploy Cloud Functions to staging:
   - Update functions deployment script for staging project
   - Verify all 13 functions deploy successfully

5. Set up Firebase App Check:
   - lib/core/services/app_check_service.dart
   - iOS: DeviceCheck (prod) / Debug provider (dev/staging)
   - Android: Play Integrity (prod) / Debug provider (dev/staging)
   - Enable enforcement in Firebase Console for Firestore, Functions, Storage

6. Set up Firebase Remote Config:
   - Store Agora App ID
   - Feature flags: enable_video_calls (boolean), max_wave_per_hour (number)
   - lib/core/services/remote_config_service.dart

7. Run flutter analyze. Fix all issues.

Do NOT deploy to production yet. Staging deployment is for testing.
```

**Expected output:**
- Multi-environment Firebase configuration
- Android flavors and iOS build configurations
- Deployment scripts for rules, indexes, and functions
- App Check setup
- Remote Config service

**Verification checklist:**
- [ ] App builds with `--dart-define=ENV=dev` and `--dart-define=ENV=staging`
- [ ] Each environment uses the correct Firebase project
- [ ] Deployment script deploys rules and indexes to staging
- [ ] Cloud Functions deploy to staging without errors
- [ ] App Check initializes with correct provider per environment
- [ ] Remote Config loads Agora App ID

---

### Session 9.2 -- CI/CD Pipeline - DONE

| Field | Value |
|---|---|
| **Goal** | Set up CI/CD pipeline for automated build, test, and deployment. |
| **Pre-requisites** | Session 9.1 complete. |
| **Agent** | `orbit-backend` |
| **Complexity** | Medium |

**Prompt:**

```
Read Documentation/TSD.md Section 13 (CI/CD Pipeline).

Create the CI/CD pipeline configuration:

1. .github/workflows/ci.yml (GitHub Actions):
   - Trigger: push to main, pull requests to main
   - Steps:
     a. Checkout code
     b. Set up Flutter (version from TSD Section 1.1)
     c. Install dependencies (flutter pub get)
     d. Run code generation (build_runner)
     e. Run analysis (flutter analyze)
     f. Run unit tests (flutter test)
     g. Build APK (flutter build apk --release --flavor staging)
     h. Build iOS (flutter build ios --release --no-codesign --flavor staging)

2. .github/workflows/deploy-staging.yml:
   - Trigger: push to main (after CI passes)
   - Steps:
     a. All CI steps
     b. Deploy Firestore rules and indexes to staging
     c. Deploy Cloud Functions to staging
     d. Upload APK as artifact

3. .github/workflows/deploy-prod.yml:
   - Trigger: manual (workflow_dispatch) or tag push (v*)
   - Steps:
     a. All CI steps with prod flavor
     b. Deploy Firestore rules and indexes to prod
     c. Deploy Cloud Functions to prod
     d. Build production APK and iOS archive
     e. Upload artifacts

4. scripts/pre-commit.sh:
   - Run flutter analyze
   - Run flutter test
   - Run build_runner (if model files changed)
   - Exit non-zero if any step fails

5. Add .github/PULL_REQUEST_TEMPLATE.md:
   - Checklist: analysis passes, tests pass, screenshots attached, no print() calls

6. Run flutter analyze. Fix all issues.
```

**Expected output:**
- 3 GitHub Actions workflow files
- Pre-commit script
- PR template

**Verification checklist:**
- [ ] CI workflow runs analysis and tests
- [ ] Staging deployment workflow deploys rules and functions
- [ ] Production deployment requires manual trigger or tag
- [ ] Pre-commit script runs analysis and tests
- [ ] Workflow uses correct Flutter version

---

### Session 9.3 -- App Store and Play Store Preparation - DONE

| Field | Value |
|---|---|
| **Goal** | Prepare app metadata, screenshots, and store listings for iOS App Store and Google Play Store. |
| **Pre-requisites** | Session 8.1 complete (UI polished). **MANUAL:** Create Apple Developer account. Create Google Play Console account. |
| **Agent** | `docs-specialist` |
| **Complexity** | Simple |

**Prompt:**

```
Read Documentation/PRD.md Section 1 (Product Vision) for tagline, mission, target market. Read .claude/agents/mobile-designer.md for brand guidelines and voice/tone.

Prepare app store listings:

1. Create Documentation/STORE_LISTING.md with:
   - App name: Roam
   - Subtitle/short description (30 chars): "Meet people nearby, right now"
   - Full description (4000 chars max): compelling description covering what Roam does, key features (check in, wave, collab, chat), privacy focus, social discovery angle. Use the brand voice: warm, direct, energetic, genuine.
   - Keywords (100 chars, comma-separated): social, nearby, meet, local, venue, connect, wave, chat, events, discover
   - Category: Social Networking
   - Content rating: 12+ (social features)
   - Privacy policy URL: placeholder
   - Support URL: placeholder

2. Create Documentation/RELEASE_NOTES_V1.md:
   - Version 1.0.0
   - "What's new" text for app stores
   - Feature highlights in user-friendly language

3. Create a screenshot spec list (Documentation/SCREENSHOT_SPEC.md):
   - List of 6 required screenshots for each platform
   - Shot 1: Discover map with venue pins ("Discover venues nearby")
   - Shot 2: Venue detail with people list ("See who's here")
   - Shot 3: Wave sent confirmation ("Wave at someone interesting")
   - Shot 4: Mutual wave celebration ("It's mutual!")
   - Shot 5: Collab confirmed with chat ("Plan to meet up")
   - Shot 6: Profile with vibes ("Express yourself")
   - Spec sizes: iPhone 6.7" (1290x2796), iPhone 6.5" (1284x2778), iPad 12.9" (2048x2732)

4. Prepare app icons:
   - Document icon requirements: iOS (1024x1024 no alpha), Android (512x512 adaptive)
   - Note that actual icon design is a manual task
```

**Expected output:**
- Store listing copy in Documentation/STORE_LISTING.md
- Release notes in Documentation/RELEASE_NOTES_V1.md
- Screenshot spec in Documentation/SCREENSHOT_SPEC.md

**Verification checklist:**
- [ ] Store description is under 4000 characters
- [ ] Short description is under 30 characters
- [ ] Keywords are under 100 characters
- [ ] Brand voice is warm, direct, energetic (not corporate)
- [ ] All 6 screenshot scenarios documented with dimensions
- [ ] No trademarked terms misused

---

### Session 9.4 -- Final Smoke Test - DONE

| Field | Value |
|---|---|
| **Goal** | Perform a final end-to-end smoke test of the 3 critical user flows on a physical device or emulator. |
| **Pre-requisites** | All previous sessions complete. **MANUAL:** Have a physical iOS device or Android device (or emulators) available. Deploy staging Cloud Functions. |
| **Agent** | `orbit-auditor` |
| **Complexity** | Simple |

**Prompt:**

```
Perform a final smoke test. Use the MCP Flutter Inspector to take screenshots at each step. Save all screenshots to .claude/sense/screenshots/smoke-test/.

Test these 3 flows:

FLOW 1: New User Onboarding
1. Launch app fresh (no existing auth)
2. Verify auth screen appears with Roam branding
3. Enter test phone number, verify OTP flow
4. Complete name + photo step
5. Select 2+ vibes
6. Grant permissions
7. Verify Discover screen loads with map
8. Screenshot each step

FLOW 2: Check In + Wave
1. From Discover, search for a venue
2. Tap venue pin, verify preview sheet opens
3. Check in (or verify proximity gating if too far)
4. Verify venue detail screen with vibe picker
5. Screenshot venue detail with people list

FLOW 3: Navigation and Profile
1. Navigate through all 4 tabs (Discover, Waves, Collabs, Profile)
2. Verify each tab loads without errors
3. Open Profile, verify vibe chips and preferences
4. Open Edit Profile, verify form pre-fills
5. Open Notification Settings, toggle a setting
6. Open Privacy Settings, verify wave filter options
7. Screenshot each screen

After testing, create a test report:
- Documentation/SMOKE_TEST_REPORT.md
- List each step with PASS/FAIL
- Note any issues found with severity
- Include screenshots references
```

**Expected output:**
- Screenshots of all smoke test steps
- Smoke test report with pass/fail for each step
- Any issues documented with severity

**Verification checklist:**
- [ ] All 3 flows complete without crashes
- [ ] Screenshots captured at each step
- [ ] Smoke test report created with pass/fail status
- [ ] Any blocking issues documented for immediate fix

---

## Agent Usage Summary

| Phase | Sessions | Primary Agent | Role |
|---|---|---|---|
| 0 Foundation | 0.1--0.5 | `orbit-backend` (3), `general-purpose` (2) | Project scaffold, Firebase setup, theming, navigation, widgets |
| 1 Auth | 1.1--1.2 | `orbit-backend` (2) | Phone auth, onboarding flow |
| 2 Discovery | 2.1--2.4 | `orbit-backend` (4) | Places API, map, venue, check-in |
| 3 Connections | 3.1--3.3 | `orbit-backend` (3) | Waves, wave screens, Cloud Functions |
| 4 Collab/Chat | 4.1--4.5 | `orbit-backend` (5) | Collab system, screens, chat, calls |
| 5 Events | 5.1 | `orbit-backend` (1) | Event CRUD, map pins, Cloud Functions |
| 6 Profile | 6.1--6.2 | `orbit-backend` (2) | Profile, settings, block/report |
| 7 Notifications | 7.1--7.2 | `orbit-backend` (2) | FCM, notification routing, remaining functions |
| 8 QA | 8.1--8.5 | `general-purpose` (1), `orbit-auditor` (3), `orbit-backend` (1) | Polish, audit, tests, bug fixes |
| 9 Pre-Launch | 9.1--9.4 | `orbit-backend` (2), `docs-specialist` (1), `orbit-auditor` (1) | Environments, CI/CD, store prep, smoke test |

**Totals:**
- `orbit-backend`: 24 sessions
- `general-purpose` (mobile-designer): 3 sessions
- `orbit-auditor`: 4 sessions
- `docs-specialist`: 1 session

---

## Tips for Success

1. **Run build_runner after every model change.** Freezed codegen must complete before `flutter analyze` will pass. Always run `dart run build_runner build --delete-conflicting-outputs` after creating or modifying any `@freezed` class.

2. **Read the referenced docs in the prompt.** Each prompt tells the agent which doc sections to read. This context is critical for correct implementation. If you skip it, the agent will make assumptions.

3. **Verify before moving on.** Complete the verification checklist for each session before starting the next one. Skipping verification compounds errors across sessions.

4. **Keep sessions focused.** Each session targets one deliverable area. Do not combine sessions or ask the agent to "also do X." Scope creep in Claude Code sessions leads to incomplete work.

5. **Handle manual steps first.** Several sessions have manual pre-requisites (Firebase Console setup, API keys, Agora account). Complete these before starting the session or the agent will hit blockers.

6. **Commit after each session.** Create a git commit after each successful session. This gives you rollback points if a later session introduces regressions.

7. **The audit report (AUDIT_REPORT.md) is the source of truth for inconsistencies.** The SDD, PRD, and TSD have some misalignments documented in the audit. The audit fixes are authoritative. When in doubt, check the audit report.

8. **Dark mode first.** The brand guidelines specify a dark-first palette (Ink background). Build and test in dark mode primarily. Light mode is secondary.

9. **Never use print().** Always use AppLogger. This is enforced by the audit agent and will be flagged as a critical issue.

10. **Bottom-up always.** For feature sessions, the build order is: enums/constants -> models -> repositories -> cubits/BLoCs -> screens -> routes. This order is specified in the architect-developer agent and prevents compile errors during development.

---

## Session Dependency Graph

```
Phase 0 (Foundation)
  0.1 ─────────────────────────────────────────────────┐
  0.2 ──────────────────────────────────┐               │
  0.3 ──────────────────┐               │               │
  0.4 ──────────────────┤               │               │
  0.5 ──────────────────┤               │               │
                        │               │               │
Phase 1 (Auth)          │               │               │
  1.1 ◄─────────────────┤◄──────────────┘               │
  1.2 ◄── 1.1           │                               │
                        │                               │
Phase 2 (Discovery)     │                               │
  2.1 ◄────────────────────────────────────────────────┘
  2.2 ◄── 2.1, 0.3, 0.4, 0.5
  2.3 ◄── 2.1, 2.2
  2.4 ◄── 2.1, 2.2, 2.3

Phase 3 (Connections)
  3.1 ◄── 2.1, 2.2, 2.3, 2.4
  3.2 ◄── 3.1
  3.3 ◄── 0.2, 3.1

Phase 4 (Collab/Chat)
  4.1 ◄── 3.1
  4.2 ◄── 4.1
  4.3 ◄── 4.1
  4.4 ◄── 3.3
  4.5 ◄── 4.1, 4.2

Phase 5 (Events)
  5.1 ◄── 2.1, 2.2, 2.3, 2.4

Phase 6 (Profile)
  6.1 ◄── 0.3, 0.4, 0.5, 1.1
  6.2 ◄── 6.1

Phase 7 (Notifications)
  7.1 ◄── 0.2, 0.4
  7.2 ◄── 3.3

Phase 8 (QA)
  8.1 ◄── all feature sessions (0.5, 1.2, 2.2-2.4, 3.2, 4.2-4.3, 5.1, 6.1-6.2, 7.1)
  8.2 ◄── 8.1
  8.3 ◄── 8.2
  8.4 ◄── 8.3
  8.5 ◄── 8.2

Phase 9 (Pre-Launch)
  9.1 ◄── 8.5
  9.2 ◄── 9.1
  9.3 ◄── 8.1
  9.4 ◄── all previous
```

**Parallelizable sessions** (can run concurrently if using separate branches):
- Phase 2 (2.1--2.4) and Phase 6 (6.1--6.2) after Phase 1 is complete
- Session 4.3 (Chat) and Session 4.2 (Collab Screens) after Session 4.1
- Session 5.1 (Events) and Session 3.1 (Waves) after Phase 2
- Session 7.1 (Notifications) can start after Phase 0
- Session 9.3 (Store Prep) can run anytime after Session 8.1

---

## Total Session Count

| Phase | Name | Sessions | Cumulative |
|---|---|---|---|
| 0 | Foundation | 5 | 5 |
| 1 | Auth and Onboarding | 2 | 7 |
| 2 | Core Discovery Loop | 4 | 11 |
| 3 | Connection Loop | 3 | 14 |
| 4 | Collab and Chat | 5 | 19 |
| 5 | Events | 1 | 20 |
| 6 | Profile and Settings | 2 | 22 |
| 7 | Notifications | 2 | 24 |
| 8 | Polish and QA | 5 | 29 |
| 9 | Pre-Launch | 4 | 33 |
| | **Total** | **33** | |

> **Note:** Session count is 33 (updated from initial estimate of 32 due to the addition of Session 4.5 for call/video integration, which is a V1 Must Have per PRD and audit report C1).

---

*End of implementation sessions guide.*
