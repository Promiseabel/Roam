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
- Register with `@injectable`, provide via `BlocProvider(create: (_) => getIt<Bloc>())`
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
- `HapticFeedback.lightImpact()` on primary buttons (Wave, Send Collab, Confirm, Check In)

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

## Brand Colors

| Name | HEX | Usage |
|---|---|---|
| Roam Violet | `#6C3EFF` | Primary brand, icons, outlines, accents |
| Roam Coral | `#FF5C5C` | Danger/destructive, alerts, emphasis |
| Roam Mint | `#3EFFD0` | Success, active states, confirmed |
| Ink | `#0B0C14` | Primary dark background |
| Ink Surface | `#12141F` | Cards, elevated surfaces |
| Ink 3 | `#1C1E2E` | Secondary surface, modal backgrounds |
| Silver | `#A3A8C3` | Secondary text, labels, metadata |
| Cloud White | `#F4F5FF` | Primary text on dark backgrounds |
| Brand Gradient | `linear-gradient(135deg, #6C3EFF 0%, #FF5C5C 60%, #3EFFD0 100%)` | Logo, CTAs, hero text |

> Use semantic color tokens (`theme.colorScheme.primary`) -- never hardcode hex in widgets.

## Typography

| Typeface | Weight | Usage |
|---|---|---|
| **Syne** | ExtraBold 800, Bold 700, SemiBold 600 | Display headings, logo, section titles |
| **DM Sans** | Regular 400, Medium 500, SemiBold 600 | Body text, UI labels, buttons |
| **Space Mono** | Regular 400, Bold 700 | Code, metadata labels, tags, timestamps |

## Buttons

- **Shape**: pill (border-radius: 100px)
- **Primary**: brand gradient background, white text
- **Outline**: transparent BG, 1.5px Violet border, Violet text
- **Ghost**: `rgba(255,255,255,0.07)` BG, Cloud White text
- **Danger**: `rgba(255,92,92,0.15)` BG, 1.5px Coral border, Coral text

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
7. MCP toolkit init  (kDebugMode && ENABLE_MCP_TOOLS only)
8. runApp(const RoamApp())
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

## Key Rules (Non-Negotiable)

- No Firebase imports in logic layer
- Soft deletes only -- never hard-delete Firestore docs
- Always `FieldValue.serverTimestamp()` -- never `DateTime.now()` for writes
- Batch writes max 499 operations
- One active check-in per user
- Chat locked until collab is confirmed or active
- No exact location shared between users
- Freezed sealed classes for all models and states -- no equatable
