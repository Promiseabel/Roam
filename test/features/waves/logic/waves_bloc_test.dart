import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/features/waves/data/models/wave_model.dart';
import 'package:roam/features/waves/logic/waves_bloc.dart';
import 'package:roam/features/waves/logic/waves_event.dart';
import 'package:roam/features/waves/logic/waves_state.dart';

import '../../../fixtures/model_factories.dart';
import '../../../helpers/mocks.dart';

void main() {
  late MockWaveRepository mockWaveRepo;

  setUp(() {
    mockWaveRepo = MockWaveRepository();
  });

  WavesBloc buildBloc() => WavesBloc(mockWaveRepo);

  /// Helper to stub all three wave streams with the given lists.
  void stubStreams({
    List<WaveModel> received = const [],
    List<WaveModel> sent = const [],
    List<WaveModel> mutual = const [],
  }) {
    when(() => mockWaveRepo.getReceivedWavesStream(any<String>()))
        .thenAnswer((_) => Stream<List<WaveModel>>.value(received));
    when(() => mockWaveRepo.getSentWavesStream(any<String>()))
        .thenAnswer((_) => Stream<List<WaveModel>>.value(sent));
    when(() => mockWaveRepo.getMutualWavesStream(any<String>()))
        .thenAnswer((_) => Stream<List<WaveModel>>.value(mutual));
  }

  group('WavesBloc', () {
    test('initial state is WavesState.initial()', () async {
      final bloc = buildBloc();
      expect(bloc.state, const WavesState.initial());
      await bloc.close();
    });

    group('WavesStarted', () {
      final receivedWave = TestFixtures.wave(
        id: 'wave-r1',
        fromUserId: 'other-user',
        toUserId: 'user-1',
      );
      final sentWave = TestFixtures.wave(
        id: 'wave-s1',
        toUserId: 'other-user',
      );
      final mutualWave = TestFixtures.wave(
        id: 'wave-m1',
        toUserId: 'other-user',
        status: 'mutual',
      );

      blocTest<WavesBloc, WavesState>(
        'emits [loading, loaded] with received/sent/mutual lists',
        build: () {
          stubStreams(
            received: [receivedWave],
            sent: [sentWave],
            mutual: [mutualWave],
          );
          return buildBloc();
        },
        act: (bloc) => bloc.add(const WavesEvent.started('user-1')),
        expect: () => [
          const WavesState.loading(),
          WavesState.loaded(
            received: [receivedWave],
            sent: [sentWave],
            mutual: [mutualWave],
          ),
        ],
        verify: (_) {
          verify(() => mockWaveRepo.getReceivedWavesStream('user-1')).called(1);
          verify(() => mockWaveRepo.getSentWavesStream('user-1')).called(1);
          verify(() => mockWaveRepo.getMutualWavesStream('user-1')).called(1);
        },
      );

      blocTest<WavesBloc, WavesState>(
        'emits [loading, loaded] with empty lists when streams are empty',
        build: () {
          stubStreams();
          return buildBloc();
        },
        act: (bloc) => bloc.add(const WavesEvent.started('user-1')),
        expect: () => [
          const WavesState.loading(),
          const WavesState.loaded(received: [], sent: [], mutual: []),
        ],
      );

      blocTest<WavesBloc, WavesState>(
        'emits [loading, error] when a stream errors with generic exception',
        build: () {
          when(() => mockWaveRepo.getReceivedWavesStream(any<String>()))
              .thenAnswer(
            (_) => Stream<List<WaveModel>>.error(Exception('network failure')),
          );
          when(() => mockWaveRepo.getSentWavesStream(any<String>()))
              .thenAnswer(
            (_) => Stream<List<WaveModel>>.value(<WaveModel>[]),
          );
          when(() => mockWaveRepo.getMutualWavesStream(any<String>()))
              .thenAnswer(
            (_) => Stream<List<WaveModel>>.value(<WaveModel>[]),
          );
          return buildBloc();
        },
        act: (bloc) => bloc.add(const WavesEvent.started('user-1')),
        expect: () => [
          const WavesState.loading(),
          const WavesState.error('Failed to load waves.'),
        ],
      );

      blocTest<WavesBloc, WavesState>(
        'emits error with userFriendlyMessage when AppException is thrown',
        build: () {
          when(() => mockWaveRepo.getReceivedWavesStream(any<String>()))
              .thenAnswer(
            (_) => Stream<List<WaveModel>>.error(
              const AppException.network(message: 'No internet connection'),
            ),
          );
          when(() => mockWaveRepo.getSentWavesStream(any<String>()))
              .thenAnswer(
            (_) => Stream<List<WaveModel>>.value(<WaveModel>[]),
          );
          when(() => mockWaveRepo.getMutualWavesStream(any<String>()))
              .thenAnswer(
            (_) => Stream<List<WaveModel>>.value(<WaveModel>[]),
          );
          return buildBloc();
        },
        act: (bloc) => bloc.add(const WavesEvent.started('user-1')),
        expect: () => [
          const WavesState.loading(),
          const WavesState.error('No internet connection'),
        ],
      );

      blocTest<WavesBloc, WavesState>(
        'emits updated loaded state when streams emit new values',
        build: () {
          // Use async* generators to emit two values with a gap
          when(() => mockWaveRepo.getReceivedWavesStream(any<String>()))
              .thenAnswer((_) async* {
            yield <WaveModel>[receivedWave];
            await Future<void>.delayed(const Duration(milliseconds: 20));
            yield <WaveModel>[receivedWave, receivedWave];
          });
          when(() => mockWaveRepo.getSentWavesStream(any<String>()))
              .thenAnswer(
            (_) => Stream<List<WaveModel>>.value([sentWave]),
          );
          when(() => mockWaveRepo.getMutualWavesStream(any<String>()))
              .thenAnswer(
            (_) => Stream<List<WaveModel>>.value([mutualWave]),
          );
          return buildBloc();
        },
        act: (bloc) => bloc.add(const WavesEvent.started('user-1')),
        wait: const Duration(milliseconds: 200),
        expect: () => [
          const WavesState.loading(),
          WavesState.loaded(
            received: [receivedWave],
            sent: [sentWave],
            mutual: [mutualWave],
          ),
          WavesState.loaded(
            received: [receivedWave, receivedWave],
            sent: [sentWave],
            mutual: [mutualWave],
          ),
        ],
      );
    });

    group('WavesRefreshRequested', () {
      final receivedWave = TestFixtures.wave(id: 'wave-r1');
      final sentWave = TestFixtures.wave(id: 'wave-s1');
      final mutualWave = TestFixtures.wave(id: 'wave-m1');

      blocTest<WavesBloc, WavesState>(
        're-subscribes to streams using stored userId',
        build: () {
          stubStreams(
            received: [receivedWave],
            sent: [sentWave],
            mutual: [mutualWave],
          );
          return buildBloc();
        },
        act: (bloc) async {
          bloc.add(const WavesEvent.started('user-1'));
          await Future<void>.delayed(const Duration(milliseconds: 100));
          bloc.add(const WavesEvent.refreshRequested());
        },
        wait: const Duration(milliseconds: 200),
        expect: () => [
          const WavesState.loading(),
          WavesState.loaded(
            received: [receivedWave],
            sent: [sentWave],
            mutual: [mutualWave],
          ),
          const WavesState.loading(),
          WavesState.loaded(
            received: [receivedWave],
            sent: [sentWave],
            mutual: [mutualWave],
          ),
        ],
        verify: (_) {
          // Called twice: once for started, once for refresh
          verify(() => mockWaveRepo.getReceivedWavesStream('user-1')).called(2);
          verify(() => mockWaveRepo.getSentWavesStream('user-1')).called(2);
          verify(() => mockWaveRepo.getMutualWavesStream('user-1')).called(2);
        },
      );

      blocTest<WavesBloc, WavesState>(
        'does nothing when no userId has been set',
        build: buildBloc,
        act: (bloc) => bloc.add(const WavesEvent.refreshRequested()),
        expect: () => <WavesState>[],
        verify: (_) {
          verifyNever(() => mockWaveRepo.getReceivedWavesStream(any<String>()));
          verifyNever(() => mockWaveRepo.getSentWavesStream(any<String>()));
          verifyNever(() => mockWaveRepo.getMutualWavesStream(any<String>()));
        },
      );
    });
  });
}
