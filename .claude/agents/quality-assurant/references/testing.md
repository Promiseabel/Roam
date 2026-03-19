# Testing Reference

Load when: writing unit tests, widget tests, BLoC tests, integration tests, or adding regression coverage for a bug.

---

## WHEN TO WRITE TESTS

- Adding a repository, datasource, or parsing/mapping logic
- Implementing or refactoring a BLoC
- Adding regression coverage for a bug fix
- Any new public API that has non-trivial logic

Do NOT write tests for:
- Pure barrel export files
- Trivial getters/setters with no logic
- Static constants

---

## TEST STRUCTURE — MIRROR SOURCE

```
lib/features/connections/
  data/
    models/connection_model.dart             ← .freezed model
    repositories/connections_repository.dart
  logic/
    connections_cubit.dart                   ← HydratedCubit / BLoC
  presentation/
    connections_page.dart

test/features/connections/
  data/
    models/connection_model_test.dart       ← DTO parsing
    repositories/connections_repository_test.dart
  presentation/
    blocs/connections_bloc_test.dart        ← all state transitions
    pages/connections_page_test.dart        ← key UI states only
```

Group tests by **behavior domain** — not by file structure. Each `group()` should describe a concept or method name.

---

## UNIT TESTS — PURE LOGIC FIRST

Test parsing, serialization, mapping, and validation before anything else. These are fast, reliable, and catch the most bugs per line of test code.

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:checks/checks.dart';

void main() {
  group('ConnectionModel.fromFirestore', () {
    test('parses all required fields correctly', () {
      final model = ConnectionModel.fromJson({
        'id': 'conn_abc',
        'targetUid': 'usr_xyz',
        'displayName': 'Alice Chen',
        'ring': 'inner',
        'connectedAt': '2025-03-04T00:00:00.000Z',
      });

      check(model.id).equals('conn_abc');
      check(model.ring).equals(OrbRing.inner);
    });

    test('handles null avatarUrl gracefully', () {
      final model = ConnectionModel.fromJson({
        'id': 'conn_abc',
        'targetUid': 'usr_xyz',
        'displayName': 'Alice',
        'ring': 'outer',
        'connectedAt': '2025-03-04T00:00:00.000Z',
        'avatarUrl': null,
      });

      check(model.avatarUrl).isNull();
    });
  });
}
```

---

## REPOSITORY TESTS — MOCK THE DATASOURCE

Use `mocktail` to isolate Firestore/network I/O. Test that:
- Success path maps data correctly to entities
- Failure path maps exceptions to typed `AppException` subclasses
- Correct Firestore paths and query parameters are called

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:checks/checks.dart';

class _MockFirestore extends Mock implements FirebaseFirestore {}
class _MockConnectionsDataSource extends Mock implements IConnectionsDataSource {}

void main() {
  late ConnectionsRepository repo;
  late _MockConnectionsDataSource mockDataSource;

  setUp(() {
    mockDataSource = _MockConnectionsDataSource();
    repo = ConnectionsRepository(dataSource: mockDataSource);
  });

  group('ConnectionsRepository.getConnections', () {
    test('returns mapped entities on success', () async {
      when(() => mockDataSource.fetchConnections(any()))
          .thenAnswer((_) async => [fakeConnectionModel]);

      final result = await repo.getConnections('usr_abc');

      check(result).isA<List<ConnectionEntity>>();
      check(result.first.displayName).equals('Alice Chen');
    });

    test('maps network errors to NetworkException', () async {
      when(() => mockDataSource.fetchConnections(any()))
          .thenThrow(Exception('timeout'));

      check(repo.getConnections('usr_abc'))
          .throws<NetworkException>();
    });

    test('maps server errors to ServerException', () async {
      when(() => mockDataSource.fetchConnections(any()))
          .thenThrow(FirebaseException(plugin: 'firestore', code: 'unavailable'));

      check(repo.getConnections('usr_abc'))
          .throws<ServerException>();
    });
  });
}
```

---

## BLOC TESTS — ALL STATE TRANSITIONS

Every BLoC event handler must have `blocTest` coverage for both success and failure paths. Use `bloc_test` package.

```dart
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockConnectionsRepository extends Mock implements IConnectionsRepository {}

void main() {
  late ConnectionsBloc bloc;
  late _MockConnectionsRepository mockRepo;

  setUp(() {
    mockRepo = _MockConnectionsRepository();
    bloc = ConnectionsBloc(repository: mockRepo);
  });

  tearDown(() => bloc.close());

  group('ConnectionsBloc — ConnectionsStarted', () {
    blocTest<ConnectionsBloc, ConnectionsState>(
      'emits [loading, success] when repository returns data',
      build: () {
        when(() => mockRepo.watchConnections(any()))
            .thenAnswer((_) => Stream.value([fakeConnection]));
        return bloc;
      },
      act: (bloc) => bloc.add(const ConnectionsEvent.started()),
      expect: () => [
        const ConnectionsState.loading(),
        ConnectionsState.success([fakeConnection]),
      ],
    );

    blocTest<ConnectionsBloc, ConnectionsState>(
      'emits [loading, failure] when repository throws',
      build: () {
        when(() => mockRepo.watchConnections(any()))
            .thenAnswer((_) => Stream.error(ServerException('boom')));
        return bloc;
      },
      act: (bloc) => bloc.add(const ConnectionsEvent.started()),
      expect: () => [
        const ConnectionsState.loading(),
        ConnectionsState.failure(Failure.server('boom')),
      ],
    );
  });

  group('ConnectionsBloc — RingChanged', () {
    blocTest<ConnectionsBloc, ConnectionsState>(
      'emits updated state with new ring assignment',
      build: () => bloc,
      seed: () => ConnectionsState.success([fakeConnection]),
      act: (bloc) => bloc.add(ConnectionsEvent.ringChanged(
        connectionId: 'conn_abc',
        newRing: OrbRing.inner,
      )),
      expect: () => [
        ConnectionsState.success([fakeConnection.copyWith(ring: OrbRing.inner)]),
      ],
    );
  });
}
```

### Multi-event ordering
When event sequence matters:
```dart
act: (bloc) async {
  bloc.add(const ConnectionsEvent.started());
  await Future<void>.delayed(Duration.zero);
  bloc.add(const ConnectionsEvent.refreshRequested());
},
```

---

## WIDGET TESTS — KEY STATES ONLY

Widget tests verify that the UI responds correctly to state — not implementation details. Focus on:
- Loading state renders correctly
- Error state shows the right message
- Success state renders data
- Critical interactions trigger the right events

```dart
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockConnectionsBloc extends MockBloc<ConnectionsEvent, ConnectionsState>
    implements ConnectionsBloc {}

void main() {
  late _MockConnectionsBloc mockBloc;

  setUp(() => mockBloc = _MockConnectionsBloc());
  tearDown(() => mockBloc.close());

  Widget buildUnderTest() => MaterialApp(
        home: BlocProvider<ConnectionsBloc>.value(
          value: mockBloc,
          child: const ConnectionsPage(),
        ),
      );

  testWidgets('shows loading skeleton while loading', (tester) async {
    when(() => mockBloc.state).thenReturn(const ConnectionsState.loading());
    await tester.pumpWidget(buildUnderTest());
    expect(find.byType(Skeletonizer), findsOneWidget); // Skeletonizer, NOT CircularProgressIndicator
  });

  testWidgets('shows connection list on success', (tester) async {
    when(() => mockBloc.state)
        .thenReturn(ConnectionsState.success([fakeConnection]));
    await tester.pumpWidget(buildUnderTest());
    expect(find.text('Alice Chen'), findsOneWidget);
  });

  testWidgets('shows error message on failure', (tester) async {
    when(() => mockBloc.state)
        .thenReturn(ConnectionsState.failure(Failure.server('boom')));
    await tester.pumpWidget(buildUnderTest());
    expect(find.byType(ErrorView), findsOneWidget);
  });

  testWidgets('dispatches started event on init', (tester) async {
    when(() => mockBloc.state).thenReturn(const ConnectionsState.initial());
    await tester.pumpWidget(buildUnderTest());
    verify(() => mockBloc.add(const ConnectionsEvent.started())).called(1);
  });
}
```

---

## INTEGRATION TESTS — CRITICAL USER FLOWS

Use `integration_test` for flows that must work end-to-end. Tag them separately so they don't run in every CI pass.

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:orbit/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Connection flow', () {
    testWidgets('user can send and accept a connection request', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Navigate to Roam
      await tester.tap(find.byKey(const Key('roam_tab')));
      await tester.pumpAndSettle();

      // Tap connect on a nearby user
      await tester.tap(find.byKey(const Key('connect_button_usr_xyz')));
      await tester.pumpAndSettle();

      expect(find.text('Request sent'), findsOneWidget);
    });
  });
}
```

```bash
# Run integration tests
flutter test integration_test/

# Run tagged tests only
flutter test --tags golden
flutter test --tags golden --update-goldens
```

---

## ASSERTIONS — USE `package:checks`

Prefer `checks` over `matcher` for clearer failure messages:

```dart
import 'package:checks/checks.dart';

// Instead of:
expect(result.id, equals('abc'));
expect(result.count, greaterThan(0));

// Use:
check(result.id).equals('abc');
check(result.count).isGreaterThan(0);
check(result.items).isNotEmpty();
check(result).isA<ConnectionEntity>();
```

---

## TEST ISOLATION RULES

- `setUp`/`tearDown` inside `group()` blocks — not at the top level
- Recreate mutable collaborators (mocks, BLoCs) per test — never share mutable state
- `tearDown(() => bloc.close())` on every BLoC test group
- Run with randomized ordering periodically to catch hidden coupling:

```bash
flutter test --test-randomize-ordering-seed random
```

---

## TESTING CHECKLIST

- [ ] Test file mirrors source file path under `test/`
- [ ] All repository methods covered: success + failure + edge cases
- [ ] All BLoC event handlers covered: success + failure paths
- [ ] `blocTest` used for all BLoC tests — not manual `add()` + `expect()`
- [ ] Widget tests cover: loading, success, error states minimum
- [ ] Mocks use `mocktail` — not hand-rolled fakes
- [ ] Assertions use `package:checks`
- [ ] `tearDown(() => bloc.close())` on every BLoC test group
- [ ] No shared mutable state between tests
- [ ] Integration tests exist for: auth flow, messaging, connections
