# Roam Coding Conventions Reference

## State Pattern (Mandatory)

All feature states use Freezed sealed classes:

```dart
@freezed
sealed class FeatureState with _$FeatureState {
  const factory FeatureState.initial() = _Initial;
  const factory FeatureState.loading() = _Loading;
  const factory FeatureState.loaded({required List<Item> items}) = _Loaded;
  const factory FeatureState.error(String message) = _Error;
}
```

## Model Pattern

Freezed with JSON serialization and Firestore converters:

```dart
@freezed
class WaveModel with _$WaveModel {
  const factory WaveModel({
    required String id,
    required String fromUserId,
    // ...
  }) = _WaveModel;

  factory WaveModel.fromJson(Map<String, dynamic> json) =>
      _$WaveModelFromJson(json);

  factory WaveModel.fromFirestore(DocumentSnapshot doc) =>
      WaveModel.fromJson(doc.data()! as Map<String, dynamic>);

  Map<String, dynamic> toFirestore() => toJson()..remove('id');
}
```

## Error Handling

```
Repository catches exceptions → throws AppException
BLoC catches AppException → converts to Failure (Freezed)
Presentation shows Failure.message via BlocConsumer
```

- `AppException` variants: network, auth, notFound, permission, validation, server, cache, unknown
- `Failure` variants: network, auth, notFound, permission, validation, server, unknown
- `Failure.fromException(e)` converts any exception to a UI-safe Failure

## BLoC Conventions

- **HydratedCubit** for state persistence (cached data on reopen)
- **Optimistic UI** for toggles, waves, likes -- update state immediately, revert on failure
- **BLoC** (not Cubit) for complex event flows with multiple event types
- Register with `@injectable` (factory) or `@lazySingleton` (shared instance)
- **AuthCubit** is `@lazySingleton` — accessed via `getIt<AuthCubit>()` in auth guard (fires before widget tree)
- Provide via `BlocProvider(create: (_) => getIt<Bloc>())` for factories, `BlocProvider.value(value: getIt<Cubit>())` for singletons
- Never use Riverpod, Provider (for state), or raw `setState` for app state

## Logging

- **Always** use `AppLogger` -- never `print()` or `debugPrint()`
- Import from `core/utils/app_logger.dart`

## UI Standards ("Shadcn-Meta")

### Loading States
- **Always** use `Skeletonizer` for loading skeletons
- **Never** use `CircularProgressIndicator` on main feeds
- Create per-screen skeleton layouts in `shared/skeleton_layouts/`

### Images
- **Always** use `CachedNetworkImage` with `placeholder` and `errorWidget`
- **Never** use `Image.network`

### Spacing
- **Always** use `Gap(n)` for margins and spacing
- **Never** use `SizedBox` for spacing purposes
- Base unit: **4px**, all spacing multiples of 4
- Scale: 4 / 8 / 12 / 16 / 24 / 32 / 48 / 64 / 80px

### Empty States
- Lucide icon + descriptive message
- **Never** show a blank screen for empty lists

### Error Display
- Wrap feature screens in `BlocConsumer`
- Listen for `.error` state, show `SnackBar` or `BottomModal`

### Animation
- Apply `flutter_animate` to Loaded states: `.animate().fadeIn().slideY()`
- Entrance: fade in + 8px upward, 300ms ease-out cubic
- Page transitions: horizontal slide, spring (stiffness 280, damping 24)
- Button press: scale to 0.96
- Success: mint glow pulse
- Error: coral + shake (3 cycles, 6px)

### Haptics
- `HapticFeedback.lightImpact()` on primary buttons (Wave, Plan Collab, Confirm, Check In)

### Widgets
- **StatelessWidget** + `BlocBuilder` by default
- Never use `setState` for app state
- Touch targets: minimum **48dp**

## Atomic Build Sequence

When implementing a new feature, follow this order:

1. `core/enums/` -- new enum types if needed
2. `[feature]/data/models/` -- Freezed models + fromFirestore/toFirestore, then run `build_runner`
3. `[feature]/data/repositories/` -- abstract interface + Firestore implementation
4. `[feature]/logic/` -- HydratedCubit or BLoC + states (optimistic UI for toggles)
5. `[feature]/presentation/` -- StatelessWidget + BlocBuilder (Skeletonizer, flutter_animate)
6. `shared/` -- extract reusable widgets if cross-feature
7. Routes -- add to GoRouter
8. `firestore.rules` -- update security rules
9. `firestore.indexes.json` -- update composite indexes

## Build Steps

```bash
flutter pub get                                           # Install deps
dart run build_runner build --delete-conflicting-outputs  # Codegen (after model changes)
flutter analyze                                           # Lint -- ZERO issues required
flutter test                                              # Run tests
```

## Theming

### Theme Files

All theme configuration lives in `lib/shared/theme/`:

| File | Purpose |
|---|---|
| `color_tokens.dart` | `ColorTokens` — semantic color constants (abstract final class) |
| `brand_gradient.dart` | `BrandGradient` — gradient definition + `gradientText()` helper |
| `text_theme.dart` | `AppTextTheme` — full Material `TextTheme` with font family assignments |
| `app_theme.dart` | `AppTheme` — `darkTheme()` and `lightTheme()` via FlexColorScheme |
| `component_themes.dart` | `ComponentThemes` — button, card, chip, input, appbar, bottom sheet overrides |

### Color Tokens (NEVER Hardcode Hex)

Always reference `ColorTokens.*` — never use raw `Color(0xFF...)` in widgets.

```dart
// GOOD
backgroundColor: ColorTokens.ink,
borderColor: ColorTokens.tangerine,

// BAD — never do this
backgroundColor: Color(0xFF0B0C14),
borderColor: Color(0xFFFF5C35),
```

Key tokens:

| Token | Color | Usage |
|---|---|---|
| `ColorTokens.tangerine` | `#FF5C35` | Primary brand, icons, outlines, accents, CTA buttons |
| `ColorTokens.hotPink` | `#FF3D8A` | Danger, emphasis, alerts, error snackbar |
| `ColorTokens.jade` | `#00C896` | Success, active states, confirmations |
| `ColorTokens.ink` | `#0B0C14` | Primary dark background, scaffold |
| `ColorTokens.inkSurface` | `#12141F` | Cards, elevated surfaces, input fills |
| `ColorTokens.ink3` | `#1C1E2E` | Secondary surface, modal backgrounds |
| `ColorTokens.silver` | `#A3A8C3` | Secondary text, labels, metadata, hints |
| `ColorTokens.cloudWhite` | `#F4F5FF` | Primary text on dark backgrounds |
| `ColorTokens.warmCream` | `#FAF7F2` | Light theme scaffold background |

Container variants exist for each brand color (e.g., `tangerineContainer`, `tangerineContainerLight`).

For Material `ColorScheme` access, use `context.colorScheme.primary` etc. — FlexColorScheme maps brand colors to the scheme.

### Typography

Font family assignments in `AppTextTheme.textTheme`:

| Typeface | TextTheme Roles | Weights |
|---|---|---|
| **Syne** | `displayLarge/Medium/Small`, `headlineLarge/Medium/Small` | ExtraBold 800, Bold 700, SemiBold 600 |
| **DM Sans** | `titleLarge/Medium/Small`, `bodyLarge/Medium/Small`, `labelLarge/Medium` | Regular 400, Medium 500, SemiBold 600 |
| **Space Mono** | `labelSmall` | Regular 400 (letterSpacing: 1) |

Access via `Theme.of(context).textTheme.bodyMedium` or a context extension.

Font families in Dart code use asset names: `'Syne'`, `'DMSans'`, `'SpaceMono'`. Fonts are bundled in `assets/fonts/`.

### Brand Gradient

The brand gradient is `Tangerine -> Hot Pink -> Jade` at 135 degrees (top-left to bottom-right), with stops at 0%, 60%, 100%.

```dart
// Access the raw gradient
BrandGradient.gradient  // LinearGradient

// Apply gradient text (logo, hero headings, CTAs)
BrandGradient.gradientText(
  child: Text('Roam', style: Theme.of(context).textTheme.displayLarge),
)
```

`BrandGradient.gradientText()` uses `ShaderMask` with `BlendMode.srcIn`.

### Theme Mode

- **Dark theme is the default** and primary experience per brand guidelines
- `AppTheme.darkTheme()` is the main theme; `AppTheme.lightTheme()` is a warm-cream adaptation
- Set `ThemeMode.dark` in `MaterialApp.router`

### Component Styling Rules

All component themes are in `ComponentThemes` (abstract final class):

**Buttons** — pill shape (`StadiumBorder`) everywhere:
- `ElevatedButton`: Tangerine bg, white text, zero elevation, 28h x 13v padding
- `OutlinedButton`: 1.5px Tangerine border, Tangerine text, transparent bg
- `TextButton` (ghost): white 7% opacity bg, Cloud White text

**Cards**: `inkSurface` bg, 16px radius, zero elevation, zero margin

**Bottom sheets**: `inkSurface` bg, 24px top radius, silver drag handle (40x4)

**Chips**: `StadiumBorder`, silver 30% border, transparent bg, tangerine 10% when selected

**Inputs**: `inkSurface` fill, 12px radius, silver 30% border, tangerine 1.5px on focus

**AppBar**: Ink bg, zero elevation, centered Syne 20/w700 title, no scroll shadow

**Bottom nav**: Ink bg, Hot Pink selected, Silver unselected, zero elevation

### Using Theme in Widgets

```dart
// Access theme data
final theme = Theme.of(context);
final colors = theme.colorScheme;
final text = theme.textTheme;

// Example usage
Text('Hello', style: text.headlineMedium),
Container(color: colors.surface),
```

When context extensions are added to `lib/shared/extensions/context_extensions.dart`, prefer shorthand like `context.theme`, `context.colorScheme`.

## Onboarding Flow Pattern

The onboarding flow uses a multi-step pattern across separate GoRouter routes:

- **OnboardingCubit** (`@injectable`, factory) — provided at app level via `MultiBlocProvider` in `RoamApp`
- Screens: `/onboarding/phone` (step 1) → `/onboarding/profile` (step 2) → `/onboarding/vibes` (step 3) → `/onboarding/permissions` (step 4)
- Each screen reads/writes to `OnboardingCubit` via `context.read<OnboardingCubit>()`
- Local UI state (text controllers, photo file, selected vibes) tracked in StatefulWidgets — synced to cubit on navigation
- `completeOnboarding()` uploads photo to Storage, updates Firestore, refreshes AuthCubit
- Auth guard automatically redirects to `/discover` once `isOnboarded = true`

### VibeType Enum

`VibeType` has 14 values total. Two static lists partition them:
- `VibeType.profileVibes` — 10 vibes for onboarding/profile (Building, Sprinting, Coffee, Open to Meet, Music, Reading, Running, Foodie, Gaming, Creative)
- `VibeType.venueVibes` — 6 vibes for check-in (Chill, Working, Reading, Listening, Social, Open to Meet)

### Services

| Service | DI | Purpose |
|---|---|---|
| `PermissionService` | `@lazySingleton` | Wraps permission_handler — location, notification, camera |
| `StorageService` | `@lazySingleton` | Wraps Firebase Storage — photo upload, returns download URL |

## Venue Data Layer Conventions

### Dio API Client Pattern

```dart
@lazySingleton
class ApiClient {
  ApiClient() : _dio = Dio(baseOptions) {
    _dio.interceptors.add(LoggingInterceptor());
  }
  Dio get dio => _dio;
}
```

- Registered as `@lazySingleton` via injectable
- Logging interceptor uses `AppLogger` (never `print()`)
- Timeouts in `ApiConstants` (10s connect, 10s receive)

### Repository Caching Pattern

```dart
// Cache-first pattern for reads:
1. Check Firestore cache
2. If fresh (< 7 days), return cached
3. If stale/missing, call API
4. Cache result in Firestore (batch for lists, single for details)
5. Return to caller
6. On API failure with stale cache, return stale cache (graceful degradation)
```

- Batch cache: `WriteBatch` with `set(merge: true)` for upsert
- Single cache: `docRef.update()` if exists, `docRef.set()` if new
- Cache failures are non-fatal (log warning, continue)

### VenueModel Extension Pattern

VenueModel uses extension methods for Firestore conversion (not factory constructors on the freezed class). This keeps the freezed class clean and allows static methods:

```dart
extension VenueModelFirestore on VenueModel {
  static VenueModel fromFirestore(DocumentSnapshot doc) { ... }
  Map<String, dynamic> toCreateMap() { ... }
  Map<String, dynamic> toUpdateMap() { ... }
  double distanceFrom(double lat, double lng) { ... }
}
```

### API Key via Dart-Define

```dart
static const String _apiKey = String.fromEnvironment('PLACES_API_KEY');
```

Add warning in constructor if empty. Build command: `--dart-define=PLACES_API_KEY=<key>`

### Services Table (Updated)

| Service | DI | Purpose |
|---|---|---|
| `FirebaseService` | `@lazySingleton` | Typed access to Firestore, Auth, Storage, Messaging |
| `PermissionService` | `@lazySingleton` | Wraps permission_handler — location, notification, camera |
| `StorageService` | `@lazySingleton` | Wraps Firebase Storage — photo upload |
| `ApiClient` | `@lazySingleton` | Configured Dio client for Google Places API |
| `LocationService` | `@lazySingleton` | Device position, distance calculations, proximity checks |

## Firebase Conventions

### main.dart Init Order

The initialization sequence in `main()` must follow this exact order:

```
1. WidgetsFlutterBinding.ensureInitialized()
2. FlutterError.onError + PlatformDispatcher.instance.onError (global error handlers)
3. Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
4. EmulatorService.connectIfEnabled()  (reads USE_EMULATORS dart-define)
5. HydratedBloc.storage = await HydratedStorage.build(...)
6. await configureDependencies()  (get_it / injectable DI)
7. unawaited(getIt<AuthCubit>().checkAuthStatus())  -- check auth before runApp
8. MCP toolkit init  (kDebugMode && ENABLE_MCP_TOOLS only)
9. runApp(const RoamApp())
```

### Dart-Defines

| Flag | Purpose | Usage |
|---|---|---|
| `USE_EMULATORS=true` | Connect to local Firebase emulators | `--dart-define=USE_EMULATORS=true` |
| `ENABLE_MCP_TOOLS=true` | Register MCP debug tools (debug mode only) | `--dart-define=ENABLE_MCP_TOOLS=true` |

### Service Registration

- `FirebaseService` and other Firebase wrappers are `@lazySingleton` via injectable
- `EmulatorService` is an `abstract final class` with static methods (not injected)
- Never hardcode Firebase project IDs in source -- use `DefaultFirebaseOptions` from `firebase_options.dart`

### Emulator Host Resolution

`EmulatorService` auto-selects the correct host:
- **Android emulator**: `10.0.2.2` (maps to host machine's localhost)
- **iOS simulator / desktop**: `localhost`

## GoRouter Conventions

### Source File

All routing lives in `lib/app.dart`. The `AppShell` widget is in `lib/shared/widgets/app_shell.dart`.

### Adding a New Route

1. **Tab root screen**: Add a new `StatefulShellBranch` inside `StatefulShellRoute.indexedStack`. Use `NoTransitionPage` for the root. Add a matching `BottomNavigationBarItem` in `AppShell`.

2. **Detail screen under a tab**: Add as a nested `GoRoute` inside the branch's root route's `routes:` list. Use `parentNavigatorKey: rootNavigatorKey` and `_buildSlideTransition` so it renders full-screen above the shell.

3. **Full-screen modal (no bottom nav)**: Add as a top-level `GoRoute` with `parentNavigatorKey: rootNavigatorKey` and `_buildFullScreenModal`.

4. **Update `allRoutePaths`**: Always add the new path to the `allRoutePaths` const list at the bottom of `app.dart` so MCP `list_routes` reports it.

5. **Import the screen**: Add the import at the top of `app.dart`.

### Transition Types

| Helper | Animation | When to Use |
|---|---|---|
| `NoTransitionPage` | None | Tab root screens only (inside `StatefulShellBranch`) |
| `_buildSlideTransition` | Horizontal slide from right, spring (stiffness 280, damping 24) | Detail/push routes (venue, wave, collab, profile sub-pages) |
| `_buildFullScreenModal` | Vertical slide up, 300ms ease-out | Onboarding screens, future modals |

### parentNavigatorKey Pattern

All non-tab-root routes set `parentNavigatorKey: rootNavigatorKey`. This pushes them onto the root navigator, rendering full-screen and hiding the bottom nav. Without this, detail screens render inside the tab branch (with bottom nav visible).

### Path Parameters

Extract via `state.pathParameters['paramName']!`. Pass to the screen's constructor:

```dart
GoRoute(
  path: 'venue/:venueId',
  parentNavigatorKey: rootNavigatorKey,
  pageBuilder: (context, state) => _buildSlideTransition(
    state,
    VenueDetailScreen(venueId: state.pathParameters['venueId']!),
  ),
),
```

### Auth Guard

Defined as `_authGuard` (passed to `GoRouter.redirect`). Currently a no-op stub returning `null`. When wired to `AuthCubit`, it will redirect unauthenticated users to `/onboarding/phone` and completed users away from `/onboarding/*` to `/discover`.

### MCP Navigation Integration

- `navigate_to_route` calls `router.go(path)` on the global `router` instance
- `list_routes` returns the `allRoutePaths` constant
- Both require `--dart-define=ENABLE_MCP_TOOLS=true` in debug mode
- The `rootNavigatorKey` and `router` are top-level in `app.dart` so `main.dart` can access them for MCP tool registration

### Tab Re-tap Behavior

In `AppShell`, tapping the already-active tab calls `navigationShell.goBranch(index, initialLocation: true)`, which resets that branch to its root route (e.g., tapping Discover while on a venue detail pops back to the map).

## Shared Widget Library

All reusable widgets live in `lib/shared/widgets/`. Use these instead of building ad-hoc equivalents.

### Buttons

| Widget | File | Usage |
|---|---|---|
| `BrandGradientButton` | `brand_gradient_button.dart` | Primary CTA — gradient bg, haptic, scale animation, loading state |
| `OutlineButton` | `outline_button.dart` | Secondary — tangerine border, optional selected state |
| `GhostButton` | `ghost_button.dart` | Tertiary — white 7% bg, cloud white text |
| `DangerButton` | `danger_button.dart` | Destructive — hotPink border + 15% tint |

### Display Widgets

| Widget | File | Usage |
|---|---|---|
| `BrandGradientText` | `brand_gradient_text.dart` | Wraps child with gradient shader (logo, hero text) |
| `UserAvatar` | `user_avatar.dart` | CachedNetworkImage circle, fallback icon, optional border |
| `UserRow` | `user_row.dart` | Avatar + name + subtitle + trailing, 56dp min height |
| `VibeChip` | `vibe_chip.dart` | Selectable chip with Lucide icon per VibeType |
| `VibePicker` | `vibe_picker.dart` | Wrap of VibeChips with max selection enforcement |
| `VenuePin` | `venue_pin.dart` | Map pin with emoji + count badge (tangerine/hotPink for events) |
| `SectionHeader` | `section_header.dart` | SpaceMono uppercase label for list sections |
| `EmptyState` | `empty_state.dart` | Icon + message + optional CTA for empty lists |

### Utility Widgets

| Widget | File | Usage |
|---|---|---|
| `ErrorSnackbar` | `error_snackbar.dart` | Static `show()` — hotPink snackbar with optional retry |
| `LoadingOverlay` | `loading_overlay.dart` | Full-screen semi-transparent overlay with spinner + message |

### Skeleton Layouts (`lib/shared/skeleton_layouts/`)

| Widget | File |
|---|---|
| `DiscoverSkeleton` | `discover_skeleton.dart` |
| `VenueDetailSkeleton` | `venue_detail_skeleton.dart` |
| `WavesListSkeleton` | `waves_list_skeleton.dart` |
| `CollabsListSkeleton` | `collabs_list_skeleton.dart` |
| `ProfileSkeleton` | `profile_skeleton.dart` |
| `ChatSkeleton` | `chat_skeleton.dart` |

### Debug

| Widget | File | Usage |
|---|---|---|
| `WidgetShowcaseScreen` | `widget_showcase_screen.dart` | Visual showcase of all widgets, route: `/showcase` |

## Flat State Pattern (for Map/Dashboard Screens)

When a screen needs to stay rendered during sub-operations (e.g., map stays visible during search), use a flat Freezed class instead of sealed variants:

```dart
@freezed
abstract class DiscoverState with _$DiscoverState {
  const factory DiscoverState({
    required List<VenueModel> venues,
    required List<MapPinData> pins,
    @Default([]) List<PlacePrediction> autocompleteResults,
    @Default(false) bool isLoading,
    String? error,
    double? userLat,
    double? userLng,
    String? selectedVenueId,
  }) = _DiscoverState;

  factory DiscoverState.initial() => const DiscoverState(venues: [], pins: []);
}
```

Use sealed variants (`initial/loading/loaded/error`) for list screens. Use flat state for screens where the main view (map, dashboard) must remain visible.

## Debounce with restartable() + delay

For search/autocomplete with `bloc_concurrency`:

```dart
on<SearchEvent>(_onSearch, transformer: restartable());

Future<void> _onSearch(SearchEvent event, Emitter emit) async {
  // restartable() cancels this future on new events
  await Future<void>.delayed(ApiConstants.autocompleteDebounce);
  // API call only fires if delay completes (no new event)
  final results = await _repo.autocomplete(query: event.query);
  emit(state.copyWith(autocompleteResults: results));
}
```

## Key Rules (Non-Negotiable)

- No Firebase imports in logic layer
- Soft deletes only -- never hard-delete Firestore docs
- Always `FieldValue.serverTimestamp()` -- never `DateTime.now()` for writes
- Batch writes max 499 operations
- One active check-in per user
- Chat gating: active = open, inactive = read-only, pending/declined/cancelled = locked, completed = read-only
- No exact location shared between users
- Freezed sealed classes for all models and states -- no equatable
