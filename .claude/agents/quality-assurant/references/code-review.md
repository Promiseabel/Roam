# Code Review Reference

Load when: reviewing a PR, diff, staged change, or any specific set of file changes.

---

## HOW TO START

```bash
# See what changed
git diff --staged
git diff --staged --stat

# Or review a specific file
git diff HEAD~1 -- lib/features/connections/
```

Read every changed file in full — not just the diff. Context matters.

---

## FULL REVIEW CHECKLIST

### Architecture (Feature-First BLoC)
- [ ] Feature is self-contained: `data/` + `logic/` + `presentation/` under `features/[name]/`
- [ ] Cross-feature deps go through `core/` or `shared/` — never import between features directly
- [ ] No Firebase imports in `logic/` layer — logic must stay pure Dart where possible
- [ ] All models/states use Freezed sealed classes — no equatable, no manual == overrides
- [ ] BLoC / HydratedCubit used for state — no Riverpod, no raw `setState` for app state
- [ ] HydratedCubit used where state should persist across app restarts
- [ ] Repositories accessed through DI (`getIt`) — not directly instantiated
- [ ] Theming uses `FlexColorScheme` semantic tokens — no hardcoded hex in widget code

### Security
- [ ] No hardcoded credentials, API keys, secrets, or tokens
- [ ] User input validated before any Firestore write
- [ ] User-generated text goes through `ContentModerator` before storage
- [ ] Firestore rules updated if new collections or fields were added
- [ ] Block list checked in messaging and connection flows
- [ ] Rate limiting applied to user-facing write operations
- [ ] No raw user input used in Firestore document paths (path injection)
- [ ] No sensitive data logged via `AppLogger` at debug level

### Data Integrity
- [ ] Soft deletes only — `deletedAt`/`deletedBy` fields, never `.delete()`
- [ ] Denormalized data (display names, avatar URLs) synced via `DenormalizedDataSyncService`
- [ ] Batch writes verified to stay under 499 operations
- [ ] All server-side timestamps use `FieldValue.serverTimestamp()` — never `DateTime.now()`
- [ ] Orphaned data handled — cascade cleanup when parent is removed
- [ ] `TimestampConverter` used consistently when reading timestamps

### Performance
- [ ] All Firestore queries have `.limit()` — no unbounded reads
- [ ] New queries cross-referenced with `firestore.indexes.json`
- [ ] Screen-scoped BLoCs closed when the page is disposed
- [ ] No heavy computation on the main isolate — use `compute()` if needed
- [ ] Images compressed before upload via `ImageUploadService`
- [ ] `ListView.builder` used for all lists — never `ListView(children: [...])`
- [ ] `const` constructors used wherever possible
- [ ] All controllers, subscriptions, timers disposed in `dispose()`

### BLoC / HydratedCubit Correctness
- [ ] Events use `@freezed` sealed classes
- [ ] States use `@freezed` sealed classes — no equatable
- [ ] HydratedCubit used where state should persist (implements `fromJson`/`toJson`)
- [ ] Optimistic UI pattern used for toggles/likes (update state before API call)
- [ ] Streams consumed via `emit.forEach` — never `.then()`
- [ ] `BlocBuilder` for UI rebuilds only — no side effects inside
- [ ] `BlocListener` for navigation, snackbars, dialogs — not `BlocBuilder`
- [ ] No BLoC-to-BLoC direct references — `StreamSubscription` used instead
- [ ] `restartable()` transformer on search/typeahead event handlers
- [ ] `blocTest` written for every new state transition

### Code Quality
- [ ] Single quotes throughout
- [ ] Trailing commas on all multi-line arguments
- [ ] `const` constructors on all eligible widgets
- [ ] 80-character line limit respected
- [ ] Doc comments (`///`) on all public APIs
- [ ] Relative imports used (not package imports within the same package)
- [ ] No `print()` — `AppLogger` only
- [ ] Error handling follows `AppException` pattern — no raw exceptions reaching UI
- [ ] No magic numbers — named constants used
- [ ] No `dynamic` type unless genuinely unavoidable

### Shadcn-Meta UI Standard
- [ ] Loading states use `Skeletonizer` — never raw `CircularProgressIndicator` on main feeds
- [ ] All network images use `CachedNetworkImage` with `placeholder` + `errorWidget` — never bare `Image.network()`
- [ ] Spacing uses `Gap` package (`Gap(16)`) — not `SizedBox(height: 16)` for margins
- [ ] Empty states show Lucide icon illustration + message — never blank screen
- [ ] Error state handled via `BlocConsumer` → SnackBar/BottomModal — never raw exception text
- [ ] Primary buttons have `HapticFeedback.lightImpact()`
- [ ] Loaded state has `flutter_animate` entrance (`.animate().fadeIn().slideY()`)
- [ ] Widgets are `StatelessWidget` + `BlocBuilder` by default — no raw `setState` for app state

### Terminology
- [ ] "Circle" for personal groups — not "group" or "layer" in UI-facing code
- [ ] "Space" for shared locations — not "room", "place", "area"
- [ ] "Orb" for visual canvas elements
- [ ] "Group" only at data model level
- [ ] "Connection" for a person in the orbit
- [ ] "Broadcast" for space-wide messages

---

## QUICK SCANS (run these first for fast wins)

```bash
# Hardcoded credentials
grep -rn "password\|secret\|apiKey\|api_key\|Bearer\|token" lib/ --include="*.dart"

# print() usage
grep -rn "print(" lib/ --include="*.dart"

# Hard deletes
grep -rn "\.delete()" lib/ --include="*.dart"

# DateTime.now() in Firestore writes (look for toFirestore alongside now())
grep -rn "DateTime.now()" lib/ --include="*.dart"

# dynamic type usage
grep -rn ": dynamic\|as dynamic" lib/ --include="*.dart"

# Firebase imports in logic layer (architecture violation)
grep -rn "firebase\|firestore\|cloud_firestore" lib/features/*/logic/ --include="*.dart"

# Unbounded Firestore reads (no .limit())
grep -rn "\.get()\|\.snapshots()" lib/ --include="*.dart"

# equatable usage (banned — use Freezed sealed classes)
grep -rn "Equatable\|equatable" lib/ --include="*.dart"

# Raw CircularProgressIndicator on feeds (use Skeletonizer)
grep -rn "CircularProgressIndicator" lib/features/*/presentation/ --include="*.dart"

# Bare Image.network (use CachedNetworkImage)
grep -rn "Image\.network" lib/ --include="*.dart"

# Hardcoded hex colors in widgets (use semantic tokens)
grep -rn "Color(0x\|Color.fromRGBO\|Color.fromARGB" lib/features/ --include="*.dart"
```

---

## COMMON ISSUES BY LAYER

### Logic layer
```dart
// ❌ Firebase import in logic layer — architecture violation
import 'package:cloud_firestore/cloud_firestore.dart';
class UserCubit extends HydratedCubit<UserState> { ... }

// ✅ Pure Dart — depend on repository interface
class UserCubit extends HydratedCubit<UserState> {
  final UserRepository _repository; // abstract interface, no Firebase
}

// ❌ equatable — BANNED, use Freezed sealed classes
sealed class UserState extends Equatable { ... }

// ✅ Freezed sealed class
@freezed
sealed class UserState with _$UserState {
  const factory UserState.initial() = _Initial;
  const factory UserState.loaded({required User user}) = _Loaded;
}
```

### Data layer
```dart
// ❌ Hard delete
await firestore.collection('users').doc(id).delete();

// ✅ Soft delete
await firestore.collection('users').doc(id).update({
  'deletedAt': FieldValue.serverTimestamp(),
  'deletedBy': currentUid,
});

// ❌ DateTime.now() on write
'createdAt': DateTime.now().toIso8601String(),

// ✅ Server timestamp
'createdAt': FieldValue.serverTimestamp(),
```

### BLoC / Cubit layer
```dart
// ❌ Side effect in BlocBuilder
BlocBuilder<FeatureBloc, FeatureState>(
  builder: (context, state) {
    if (state is FeatureFailure) {
      ScaffoldMessenger.of(context).showSnackBar(...); // ❌ side effect in builder
    }
    return const SizedBox.shrink();
  },
)

// ✅ BlocConsumer — errors in listener, UI in builder
BlocConsumer<FeatureBloc, FeatureState>(
  listener: (context, state) {
    state.maybeWhen(
      error: (msg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg))),
      orElse: () {},
    );
  },
  builder: (context, state) {
    return state.when(
      initial: () => const SizedBox.shrink(),
      loading: () => const FeatureSkeleton(), // Skeletonizer, NOT CircularProgressIndicator
      loaded: (data) => FeatureList(items: data).animate().fadeIn().slideY(),
      error: (_) => const ErrorIllustration(),
    );
  },
)
```

### Presentation layer
```dart
// ❌ Raw CircularProgressIndicator on main feed
loading: () => const Center(child: CircularProgressIndicator()),

// ✅ Skeletonizer that mirrors loaded layout
loading: () => const FeatureListSkeleton(),

// ❌ Bare Image.network
Image.network(user.avatarUrl)

// ✅ CachedNetworkImage with placeholder + error
CachedNetworkImage(
  imageUrl: user.avatarUrl,
  placeholder: (_, __) => const AvatarSkeleton(),
  errorWidget: (_, __, ___) => const Icon(LucideIcons.user),
)

// ❌ SizedBox for spacing
SizedBox(height: 16)

// ✅ Gap package
const Gap(16)

// ❌ Missing const — rebuilds unnecessarily
Text('Welcome back')

// ✅ const everywhere possible
const Text('Welcome back')

// ❌ Missing dispose
class _MyWidgetState extends State<MyWidget> {
  final _controller = TextEditingController();
  // no dispose() — memory leak
}

// ✅ Always dispose
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}

// ❌ Blank screen for empty list
if (items.isEmpty) return const SizedBox.shrink();

// ✅ Lucide icon illustration + message
if (items.isEmpty) return const EmptyState(
  icon: LucideIcons.inbox,
  message: 'No items yet',
);
```
