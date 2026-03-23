import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:roam/features/collabs/data/models/collab_model.dart';
import 'package:roam/features/collabs/logic/collabs_list_cubit.dart';
import 'package:roam/features/collabs/logic/collabs_list_state.dart';

import '../../../fixtures/model_factories.dart';
import '../../../helpers/mocks.dart';

class MockStorage extends Mock implements Storage {}

void main() {
  late MockCollabRepository mockCollabRepository;
  late Storage mockStorage;

  setUp(() {
    mockStorage = MockStorage();
    HydratedBloc.storage = mockStorage;

    // Stub storage methods so HydratedCubit doesn't throw.
    when(() => mockStorage.read(any())).thenReturn(null);
    when(
      () => mockStorage.write(any(), any<dynamic>()),
    ).thenAnswer((_) async {});
    when(() => mockStorage.delete(any())).thenAnswer((_) async {});
    when(() => mockStorage.clear()).thenAnswer((_) async {});

    mockCollabRepository = MockCollabRepository();
  });

  group('CollabsListCubit', () {
    test('initial state is CollabsListState.initial()', () {
      final cubit = CollabsListCubit(mockCollabRepository);
      expect(cubit.state, const CollabsListState.initial());
      addTearDown(cubit.close);
    });

    blocTest<CollabsListCubit, CollabsListState>(
      'start() emits loading then loaded with correctly partitioned collabs',
      build: () {
        when(() => mockCollabRepository.getCollabsForUser('user-1'))
            .thenAnswer(
          (_) => Stream.value([
            TestFixtures.collab(
              id: 'c1',
              status: 'active',
              origin: 'spontaneous',
            ),
            TestFixtures.collab(id: 'c2', status: 'confirmed'),
            TestFixtures.collab(
              id: 'c3',
              status: 'confirmed',
              origin: 'planned',
            ),
            TestFixtures.collab(id: 'c4', status: 'inactive'),
            TestFixtures.collab(id: 'c5', status: 'completed'),
            TestFixtures.collab(id: 'c6', status: 'declined'),
          ]),
        );
        return CollabsListCubit(mockCollabRepository);
      },
      act: (cubit) => cubit.start('user-1'),
      expect: () => [
        const CollabsListState.loading(),
        isA<CollabsListLoaded>()
            .having((s) => s.now.length, 'now length', 1)
            .having((s) => s.planned.length, 'planned length', 2)
            .having((s) => s.recent.length, 'recent length', 1)
            .having((s) => s.past.length, 'past length', 2),
      ],
    );

    blocTest<CollabsListCubit, CollabsListState>(
      'spontaneous active collabs go to now list',
      build: () {
        when(() => mockCollabRepository.getCollabsForUser('user-1'))
            .thenAnswer(
          (_) => Stream.value([
            TestFixtures.collab(
              id: 'c1',
              status: 'active',
              origin: 'spontaneous',
            ),
            TestFixtures.collab(
              id: 'c2',
              status: 'active',
              origin: 'spontaneous',
            ),
          ]),
        );
        return CollabsListCubit(mockCollabRepository);
      },
      act: (cubit) => cubit.start('user-1'),
      expect: () => [
        const CollabsListState.loading(),
        isA<CollabsListLoaded>()
            .having((s) => s.now.length, 'now length', 2)
            .having((s) => s.now.first.id, 'first now id', 'c1')
            .having((s) => s.now.last.id, 'last now id', 'c2')
            .having((s) => s.planned, 'planned', isEmpty)
            .having((s) => s.recent, 'recent', isEmpty)
            .having((s) => s.past, 'past', isEmpty),
      ],
    );

    blocTest<CollabsListCubit, CollabsListState>(
      'planned collabs (pending/confirmed/active non-spontaneous) go to planned',
      build: () {
        when(() => mockCollabRepository.getCollabsForUser('user-1'))
            .thenAnswer(
          (_) => Stream.value([
            // pending (default status) + explicit planned origin
            TestFixtures.collab(id: 'c1', origin: 'planned'),
            TestFixtures.collab(
              id: 'c2',
              status: 'confirmed',
              origin: 'planned',
            ),
            TestFixtures.collab(
              id: 'c3',
              status: 'active',
              origin: 'planned',
            ),
            // null origin defaults to planned; pending is default status
            TestFixtures.collab(id: 'c4'),
          ]),
        );
        return CollabsListCubit(mockCollabRepository);
      },
      act: (cubit) => cubit.start('user-1'),
      expect: () => [
        const CollabsListState.loading(),
        isA<CollabsListLoaded>()
            .having((s) => s.planned.length, 'planned length', 4)
            .having((s) => s.now, 'now', isEmpty),
      ],
    );

    blocTest<CollabsListCubit, CollabsListState>(
      'inactive collabs go to recent list',
      build: () {
        when(() => mockCollabRepository.getCollabsForUser('user-1'))
            .thenAnswer(
          (_) => Stream.value([
            TestFixtures.collab(id: 'c1', status: 'inactive'),
            TestFixtures.collab(id: 'c2', status: 'inactive'),
          ]),
        );
        return CollabsListCubit(mockCollabRepository);
      },
      act: (cubit) => cubit.start('user-1'),
      expect: () => [
        const CollabsListState.loading(),
        isA<CollabsListLoaded>()
            .having((s) => s.recent.length, 'recent length', 2)
            .having((s) => s.now, 'now', isEmpty)
            .having((s) => s.planned, 'planned', isEmpty)
            .having((s) => s.past, 'past', isEmpty),
      ],
    );

    blocTest<CollabsListCubit, CollabsListState>(
      'done collabs (completed/declined/cancelled) go to past list',
      build: () {
        when(() => mockCollabRepository.getCollabsForUser('user-1'))
            .thenAnswer(
          (_) => Stream.value([
            TestFixtures.collab(id: 'c1', status: 'completed'),
            TestFixtures.collab(id: 'c2', status: 'declined'),
            TestFixtures.collab(id: 'c3', status: 'cancelled'),
          ]),
        );
        return CollabsListCubit(mockCollabRepository);
      },
      act: (cubit) => cubit.start('user-1'),
      expect: () => [
        const CollabsListState.loading(),
        isA<CollabsListLoaded>()
            .having((s) => s.past.length, 'past length', 3)
            .having((s) => s.now, 'now', isEmpty)
            .having((s) => s.planned, 'planned', isEmpty)
            .having((s) => s.recent, 'recent', isEmpty),
      ],
    );

    blocTest<CollabsListCubit, CollabsListState>(
      'empty stream emits loaded with empty lists',
      build: () {
        when(() => mockCollabRepository.getCollabsForUser('user-1'))
            .thenAnswer((_) => Stream.value(<CollabModel>[]));
        return CollabsListCubit(mockCollabRepository);
      },
      act: (cubit) => cubit.start('user-1'),
      expect: () => [
        const CollabsListState.loading(),
        const CollabsListState.loaded(
          now: [],
          planned: [],
          recent: [],
          past: [],
        ),
      ],
    );

    blocTest<CollabsListCubit, CollabsListState>(
      'stream error emits error state',
      build: () {
        when(() => mockCollabRepository.getCollabsForUser('user-1'))
            .thenAnswer(
          (_) => Stream<List<CollabModel>>.error(Exception('Network failure')),
        );
        return CollabsListCubit(mockCollabRepository);
      },
      act: (cubit) => cubit.start('user-1'),
      expect: () => [
        const CollabsListState.loading(),
        const CollabsListState.error('Failed to load collabs.'),
      ],
    );

    blocTest<CollabsListCubit, CollabsListState>(
      'start() with empty userId does not emit',
      build: () => CollabsListCubit(mockCollabRepository),
      act: (cubit) => cubit.start(''),
      expect: () => <CollabsListState>[],
      verify: (_) {
        verifyNever(
          () => mockCollabRepository.getCollabsForUser(any<String>()),
        );
      },
    );
  });
}
