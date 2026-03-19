# BLoC State Management Reference

Load when: designing BLoC state flows, writing events/states, wiring BLoC to UI, or reviewing any `*_bloc.dart`, `*_cubit.dart`, `*_state.dart`, `*_event.dart` file.

**Priority: P0 — this is the state management standard for Reach. Never use Riverpod. Never use equatable (use Freezed sealed classes).**

---

## STATE DESIGN WORKFLOW

Always design in this order — never start with the BLoC implementation:

1. **Define Events**: What user actions or system events happen? (`UserTappedSend`, `ConnectionsLoaded`, `SearchQueryChanged`)
2. **Define States**: What does the UI need to show? (`Initial`, `Loading`, `Success(data)`, `Failure(error)`)
3. **Implement BLoC**: Map events to states using `on<Event>`
4. **Connect UI**: `BlocBuilder` for rebuilds, `BlocListener` for side effects — never mix

---

## CANONICAL TEMPLATES (Use Freezed)

### Feature State — Union Type (preferred for async data)

```dart
// feature_state.dart
part of 'feature_bloc.dart';

@freezed
sealed class FeatureState with _$FeatureState {
  const factory FeatureState.initial() = _Initial;
  const factory FeatureState.loading() = _Loading;
  const factory FeatureState.success(List<Data> data) = _Success;
  const factory FeatureState.failure(Failure failure) = _Failure;
}
```

### Feature State — Flat State (preferred for complex screens with multiple fields)

```dart
// feature_state.dart
part of 'feature_bloc.dart';

@freezed
sealed class FeatureState with _$FeatureState {
  const factory FeatureState({
    required List<Data> data,
    required Failure? failure,
    required bool isLoading,
  }) = _FeatureState;
}
```

### Feature Event

```dart
// feature_event.dart
part of 'feature_bloc.dart';

@freezed
sealed class FeatureEvent with _$FeatureEvent {
  const factory FeatureEvent.started() = _Started;
  const factory FeatureEvent.refreshRequested() = _RefreshRequested;
  const factory FeatureEvent.itemSelected(String id) = _ItemSelected;
}
```

### BLoC Implementation

```dart
// feature_bloc.dart
@injectable
class FeatureBloc extends Bloc<FeatureEvent, FeatureState> {
  final FeatureRepository _repository;

  FeatureBloc(this._repository) : super(const FeatureState.initial()) {
    on<_Started>(_onStarted);
    on<_RefreshRequested>(_onRefreshRequested);
    // Search/typeahead: use restartable() to cancel in-flight requests
    on<_SearchQueryChanged>(_onSearchQueryChanged, transformer: restartable());
  }

  // Real-time stream: use emit.forEach — never .then(), never StreamBuilder
  Future<void> _onStarted(_Started event, Emitter<FeatureState> emit) async {
    emit(const FeatureState.loading());
    await emit.forEach(
      _repository.watchData(),
      onData: (data) => FeatureState.success(data),
      onError: (e, _) => FeatureState.failure(Failure.fromException(e)),
    );
  }

  // One-shot async: use await
  Future<void> _onRefreshRequested(
    _RefreshRequested event,
    Emitter<FeatureState> emit,
  ) async {
    emit(const FeatureState.loading());
    final result = await _repository.getData();
    result.fold(
      (failure) => emit(FeatureState.failure(failure)),
      (data) => emit(FeatureState.success(data)),
    );
  }
}
```

---

## HYDRATED CUBIT — Persistent State

Use `HydratedCubit` when state should survive app restarts (user data, preferences, cached feeds). The user sees cached data instantly on reopen, then live data streams in.

```dart
class FeatureCubit extends HydratedCubit<FeatureState> {
  final FeatureRepository _repository;

  FeatureCubit(this._repository) : super(const FeatureState.initial());

  Future<void> load() async {
    emit(const FeatureState.loading());
    try {
      final data = await _repository.getData();
      emit(FeatureState.success(data));
    } catch (e) {
      emit(FeatureState.failure(Failure.fromException(e)));
    }
  }

  /// Optimistic UI — update state before API call completes
  Future<void> toggleLike(String itemId) async {
    final current = state;
    if (current is! _Success) return;
    // Optimistic: update UI immediately
    final updated = current.data.map((item) =>
      item.id == itemId ? item.copyWith(isLiked: !item.isLiked) : item
    ).toList();
    emit(FeatureState.success(updated));
    // Then sync with backend
    try {
      await _repository.toggleLike(itemId);
    } catch (e) {
      emit(current); // Revert on failure
    }
  }

  @override
  FeatureState? fromJson(Map<String, dynamic> json) => FeatureState.fromJson(json);
  @override
  Map<String, dynamic>? toJson(FeatureState state) => state.toJson();
}
```

**When to use HydratedCubit vs BLoC:**
- **HydratedCubit**: Simple state transitions, persistence needed, no complex event transformers
- **BLoC**: Complex event mapping, `restartable()` transformers, multiple event streams

**NEVER use equatable.** All state classes must use Freezed sealed classes.

---

## UI WIRING

### BlocBuilder — UI that rebuilds on state change

```dart
BlocBuilder<FeatureBloc, FeatureState>(
  // buildWhen: only rebuild when specific state changes (optimization)
  buildWhen: (prev, curr) => prev != curr,
  builder: (context, state) {
    return state.when(
      initial: () => const SizedBox.shrink(),
      loading: () => const FeatureListSkeleton(), // Skeletonizer — NEVER raw CircularProgressIndicator
      success: (data) => FeatureList(items: data).animate().fadeIn().slideY(), // flutter_animate on loaded
      failure: (failure) => ErrorView(failure: failure),
    );
  },
)
```

### BlocListener — Side effects only (navigation, snackbars, dialogs)

```dart
BlocListener<FeatureBloc, FeatureState>(
  listenWhen: (prev, curr) => curr is _Failure && prev is! _Failure,
  listener: (context, state) {
    state.whenOrNull(
      failure: (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(failure.message)),
        );
      },
    );
  },
  child: const FeatureView(),
)
```

### BlocConsumer — Both rebuilds AND side effects (use sparingly)

```dart
BlocConsumer<FeatureBloc, FeatureState>(
  listenWhen: (prev, curr) => curr is _Failure,
  listener: (context, state) { /* side effects */ },
  buildWhen: (prev, curr) => curr is! _Failure,
  builder: (context, state) { /* UI */ },
)
```

### Providing BLoC

```dart
// Single page
BlocProvider(
  create: (context) => getIt<FeatureBloc>()..add(const FeatureEvent.started()),
  child: const FeaturePage(),
)

// Multiple BLoCs
MultiBlocProvider(
  providers: [
    BlocProvider(create: (_) => getIt<FeatureBloc>()..add(const FeatureEvent.started())),
    BlocProvider(create: (_) => getIt<OtherBloc>()),
  ],
  child: const FeaturePage(),
)
```

---

## ANTI-PATTERNS — NEVER DO THESE

```dart
// ❌ .then() — use await or emit.forEach
_repository.getData().then((result) => emit(FeatureState.success(result)));

// ✅ Correct
final result = await _repository.getData();
emit(FeatureState.success(result));

// ❌ BLoC-to-BLoC direct reference
class ABloc extends Bloc<...> {
  final BBloc bBloc; // Never inject another BLoC
}

// ✅ Correct — use StreamSubscription
class ABloc extends Bloc<...> {
  late final StreamSubscription _sub;
  ABloc(BBloc bBloc) : ... {
    _sub = bBloc.stream.listen((state) => add(SomeEvent()));
  }
  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }
}

// ❌ Logic in BlocBuilder
BlocBuilder<FeatureBloc, FeatureState>(
  builder: (context, state) {
    final sorted = state.data.sort(...); // Logic in builder — wrong
    return ListView(children: sorted.map(...).toList());
  },
)

// ✅ Logic in BLoC, builder only renders
```

---

## TESTING BLOCS

Every BLoC handler must have a `blocTest`:

```dart
void main() {
  late FeatureBloc bloc;
  late MockFeatureRepository mockRepo;

  setUp(() {
    mockRepo = MockFeatureRepository();
    bloc = FeatureBloc(mockRepo);
  });

  tearDown(() => bloc.close());

  blocTest<FeatureBloc, FeatureState>(
    'emits [loading, success] when data loads successfully',
    build: () {
      when(mockRepo.getData()).thenAnswer((_) async => Right(mockData));
      return bloc;
    },
    act: (bloc) => bloc.add(const FeatureEvent.started()),
    expect: () => [
      const FeatureState.loading(),
      FeatureState.success(mockData),
    ],
  );

  blocTest<FeatureBloc, FeatureState>(
    'emits [loading, failure] when repository throws',
    build: () {
      when(mockRepo.getData()).thenAnswer((_) async => Left(ServerFailure()));
      return bloc;
    },
    act: (bloc) => bloc.add(const FeatureEvent.started()),
    expect: () => [
      const FeatureState.loading(),
      FeatureState.failure(ServerFailure()),
    ],
  );
}
```

---

## BLoC VERIFICATION CHECKLIST

- [ ] Initial state defined and tested?
- [ ] `blocTest` written for ALL state transitions?
- [ ] No complex logic in `BlocBuilder` — only rendering?
- [ ] Navigation and Snackbars in `BlocListener`, not `BlocBuilder`?
- [ ] Streams consumed via `emit.forEach`, not `.then()`?
- [ ] No BLoC-to-BLoC direct references — using `StreamSubscription`?
- [ ] `close()` overridden if any subscriptions need cancelling?
- [ ] `restartable()` transformer used for search/typeahead?
