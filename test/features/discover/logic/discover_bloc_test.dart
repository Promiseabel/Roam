import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mocktail/mocktail.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/features/discover/data/models/map_pin_data.dart';
import 'package:roam/features/discover/logic/discover_bloc.dart';
import 'package:roam/features/discover/logic/discover_event.dart';
import 'package:roam/features/discover/logic/discover_state.dart';

import '../../../fixtures/model_factories.dart';
import '../../../helpers/mocks.dart';

class MockPosition extends Mock implements Position {}

void main() {
  late MockVenueRepository venueRepository;
  late MockLocationService locationService;
  late MockPosition position;

  final tVenue = TestFixtures.venue();
  final tVenues = [tVenue];
  final tPin = MapPinData(
    placeId: tVenue.placeId,
    name: tVenue.name,
    latitude: tVenue.latitude,
    longitude: tVenue.longitude,
    checkInCount: tVenue.activeCheckInCount,
  );
  final tPins = [tPin];
  final tPrediction = TestFixtures.prediction();

  setUp(() {
    venueRepository = MockVenueRepository();
    locationService = MockLocationService();
    position = MockPosition();

    when(() => position.latitude).thenReturn(37.7749);
    when(() => position.longitude).thenReturn(-122.4194);
  });

  DiscoverBloc buildBloc() => DiscoverBloc(venueRepository, locationService);

  group('DiscoverBloc', () {
    test('initial state is DiscoverState.initial()', () {
      final bloc = buildBloc();
      expect(bloc.state, equals(DiscoverState.initial()));
      addTearDown(bloc.close);
    });

    blocTest<DiscoverBloc, DiscoverState>(
      'DiscoverStarted loads nearby venues and emits loaded state',
      setUp: () {
        when(() => locationService.getCurrentPosition())
            .thenAnswer((_) async => position);
        when(
          () => venueRepository.searchNearby(
            lat: any<double>(named: 'lat'),
            lng: any<double>(named: 'lng'),
          ),
        ).thenAnswer((_) async => tVenues);
      },
      build: buildBloc,
      act: (bloc) => bloc.add(const DiscoverStarted()),
      expect: () => [
        DiscoverState.initial().copyWith(isLoading: true),
        DiscoverState(
          venues: tVenues,
          pins: tPins,
          userLat: 37.7749,
          userLng: -122.4194,
        ),
      ],
      verify: (_) {
        verify(() => locationService.getCurrentPosition()).called(1);
        verify(
          () => venueRepository.searchNearby(
            lat: 37.7749,
            lng: -122.4194,
          ),
        ).called(1);
      },
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'DiscoverStarted emits error when location fails with AppException',
      setUp: () {
        when(() => locationService.getCurrentPosition()).thenThrow(
          const AppException.location(message: 'Location permission denied.'),
        );
      },
      build: buildBloc,
      act: (bloc) => bloc.add(const DiscoverStarted()),
      expect: () => [
        DiscoverState.initial().copyWith(isLoading: true),
        DiscoverState.initial().copyWith(
          error: 'Location permission denied.',
        ),
      ],
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'DiscoverStarted emits generic error on unexpected exception',
      setUp: () {
        when(() => locationService.getCurrentPosition())
            .thenThrow(Exception('timeout'));
      },
      build: buildBloc,
      act: (bloc) => bloc.add(const DiscoverStarted()),
      expect: () => [
        DiscoverState.initial().copyWith(isLoading: true),
        DiscoverState.initial().copyWith(
          error: 'An unexpected error occurred.',
        ),
      ],
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'DiscoverVenueSelected updates selectedVenueId and resets session token',
      setUp: () {
        when(() => venueRepository.resetSessionToken()).thenReturn(null);
      },
      build: buildBloc,
      act: (bloc) => bloc.add(const DiscoverVenueSelected('place-42')),
      expect: () => [
        DiscoverState.initial().copyWith(selectedVenueId: 'place-42'),
      ],
      verify: (_) {
        verify(() => venueRepository.resetSessionToken()).called(1);
      },
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'DiscoverErrorCleared clears error from state',
      seed: () => DiscoverState.initial().copyWith(error: 'Some error'),
      build: buildBloc,
      act: (bloc) => bloc.add(const DiscoverErrorCleared()),
      expect: () => [
        DiscoverState.initial(),
      ],
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'DiscoverSearchQueryChanged fetches autocomplete results',
      setUp: () {
        when(
          () => venueRepository.autocomplete(
            query: any<String>(named: 'query'),
            lat: any<double>(named: 'lat'),
            lng: any<double>(named: 'lng'),
          ),
        ).thenAnswer((_) async => [tPrediction]);
      },
      seed: () => DiscoverState.initial().copyWith(
        userLat: 37.7749,
        userLng: -122.4194,
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(const DiscoverSearchQueryChanged('Coffee')),
      wait: const Duration(milliseconds: 500),
      expect: () => [
        DiscoverState.initial().copyWith(
          userLat: 37.7749,
          userLng: -122.4194,
          autocompleteResults: [tPrediction],
        ),
      ],
      verify: (_) {
        verify(
          () => venueRepository.autocomplete(
            query: 'Coffee',
            lat: 37.7749,
            lng: -122.4194,
          ),
        ).called(1);
      },
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'DiscoverSearchQueryChanged with empty query clears results',
      seed: () => DiscoverState.initial().copyWith(
        autocompleteResults: [tPrediction],
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(const DiscoverSearchQueryChanged('  ')),
      expect: () => [
        DiscoverState.initial(),
      ],
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'DiscoverMapMoved fetches venues in bounds',
      setUp: () {
        when(
          () => venueRepository.getVenuesInBounds(
            neLat: any<double>(named: 'neLat'),
            neLng: any<double>(named: 'neLng'),
            swLat: any<double>(named: 'swLat'),
            swLng: any<double>(named: 'swLng'),
          ),
        ).thenAnswer((_) async => tVenues);
      },
      build: buildBloc,
      act: (bloc) => bloc.add(
        DiscoverMapMoved(
          bounds: LatLngBounds(
            southwest: const LatLng(37, -123),
            northeast: const LatLng(38, -122),
          ),
        ),
      ),
      expect: () => [
        DiscoverState(venues: tVenues, pins: tPins),
      ],
      verify: (_) {
        verify(
          () => venueRepository.getVenuesInBounds(
            neLat: 38,
            neLng: -122,
            swLat: 37,
            swLng: -123,
          ),
        ).called(1);
      },
    );
  });
}
