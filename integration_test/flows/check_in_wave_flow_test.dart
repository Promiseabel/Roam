import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:roam/app.dart';
import 'package:roam/features/check_in/data/models/check_in_model.dart';
import 'package:roam/features/discover/data/models/venue_model.dart';
import 'package:roam/features/privacy/data/models/blocked_user_model.dart';
import 'package:roam/features/waves/data/models/wave_model.dart';

import '../helpers/test_app.dart';

void main() {
  // ── Fixtures ────────────────────────────────────────────────────────────────

  final now = DateTime(2026, 1, 15, 14);

  final venueFixture = VenueModel(
    placeId: 'place-1',
    name: 'The Coffee Lab',
    address: '123 Main St, New York, NY',
    latitude: 40.7128,
    longitude: -74.0060,
    types: const ['cafe', 'food'],
    photoReference: 'photo-ref-1',
    lastRefreshedAt: now,
    createdAt: now,
    updatedAt: now,
  );

  final myCheckIn = CheckInModel(
    id: 'checkin-1',
    userId: 'test-user-1',
    venueId: 'place-1',
    vibe: 'coffee',
    status: 'active',
    venueName: 'The Coffee Lab',
    userName: 'Tester',
    checkedInAt: now,
    expiresAt: now.add(const Duration(hours: 4)),
  );

  final otherUserCheckIn = CheckInModel(
    id: 'checkin-2',
    userId: 'other-user-1',
    venueId: 'place-1',
    vibe: 'music',
    status: 'active',
    venueName: 'The Coffee Lab',
    userName: 'Alex',
    checkedInAt: now.subtract(const Duration(minutes: 10)),
    expiresAt: now.add(const Duration(hours: 4)),
    userPhotoUrl: 'https://example.com/alex.jpg',
  );

  final waveFixture = WaveModel(
    id: 'wave-1',
    fromUserId: 'test-user-1',
    toUserId: 'other-user-1',
    venueId: 'place-1',
    status: 'sent',
    fromUserName: 'Tester',
    toUserName: 'Alex',
    venueName: 'The Coffee Lab',
    createdAt: now,
    expiresAt: now.add(const Duration(hours: 2)),
    toUserPhotoUrl: 'https://example.com/alex.jpg',
  );

  // ── Setup ───────────────────────────────────────────────────────────────────

  setUpAll(() async {
    await initTestEnvironment();

    // Register fallback values for mocktail any() matchers.
    registerFallbackValue(venueFixture);
  });

  group('Check-in and wave flow', () {
    testWidgets(
      'navigate to venue, check in, see people, send wave',
      (tester) async {
        // ── 1. Seed authenticated user ────────────────────────────────────
        await seedAuthenticated();

        // ── 2. Stub repositories ──────────────────────────────────────────

        // Venue repository
        when(() => mockVenueRepo.getVenueDetail(any()))
            .thenAnswer((_) async => venueFixture);
        when(
          () => mockVenueRepo.searchNearby(
            lat: any(named: 'lat'),
            lng: any(named: 'lng'),
            radiusMeters: any(named: 'radiusMeters'),
            type: any(named: 'type'),
          ),
        ).thenAnswer((_) async => [venueFixture]);
        when(
          () => mockVenueRepo.getVenuesInBounds(
            neLat: any(named: 'neLat'),
            neLng: any(named: 'neLng'),
            swLat: any(named: 'swLat'),
            swLng: any(named: 'swLng'),
          ),
        ).thenAnswer((_) async => [venueFixture]);

        // Check-in repository — no active check-in initially
        when(() => mockCheckInRepo.getUserActiveCheckIn(any()))
            .thenAnswer((_) async => null);
        when(() => mockCheckInRepo.getActiveCheckInsStream(any()))
            .thenAnswer((_) => Stream.value([otherUserCheckIn]));
        when(
          () => mockCheckInRepo.checkIn(
            userId: any(named: 'userId'),
            venueId: any(named: 'venueId'),
            vibe: any(named: 'vibe'),
            venueName: any(named: 'venueName'),
            userName: any(named: 'userName'),
            userPhotoUrl: any(named: 'userPhotoUrl'),
            eventId: any(named: 'eventId'),
          ),
        ).thenAnswer((_) async => myCheckIn);
        when(() => mockCheckInRepo.updateVibe(any(), any()))
            .thenAnswer((_) async {});

        // Location service — within proximity
        when(
          () => mockLocationService.isWithinProximity(
            venueLat: any(named: 'venueLat'),
            venueLng: any(named: 'venueLng'),
            radiusMeters: any(named: 'radiusMeters'),
          ),
        ).thenAnswer((_) async => true);

        // Wave repository
        when(
          () => mockWaveRepo.getExistingWave(
            fromUserId: any(named: 'fromUserId'),
            toUserId: any(named: 'toUserId'),
            venueId: any(named: 'venueId'),
          ),
        ).thenAnswer((_) async => null);
        when(
          () => mockWaveRepo.sendWave(
            fromUserId: any(named: 'fromUserId'),
            toUserId: any(named: 'toUserId'),
            venueId: any(named: 'venueId'),
            fromUserName: any(named: 'fromUserName'),
            toUserName: any(named: 'toUserName'),
            venueName: any(named: 'venueName'),
            fromUserPhotoUrl: any(named: 'fromUserPhotoUrl'),
            toUserPhotoUrl: any(named: 'toUserPhotoUrl'),
          ),
        ).thenAnswer((_) async => waveFixture);
        when(() => mockWaveRepo.getReceivedWavesStream(any()))
            .thenAnswer((_) => Stream.value(<WaveModel>[]));
        when(() => mockWaveRepo.getSentWavesStream(any()))
            .thenAnswer((_) => Stream.value(<WaveModel>[]));
        when(() => mockWaveRepo.getMutualWavesStream(any()))
            .thenAnswer((_) => Stream.value(<WaveModel>[]));

        // Profile repository
        when(() => mockProfileRepo.getProfile(any()))
            .thenAnswer((_) async => testUser);

        // Block repository — returns a stream, no arguments
        when(() => mockBlockRepo.getBlockedUsers())
            .thenAnswer((_) => Stream.value(<BlockedUserModel>[]));

        // Auth repo stubs for watch
        when(() => mockAuthRepo.watchCurrentUser())
            .thenAnswer((_) => Stream.value(testUser));
        when(() => mockAuthRepo.getCurrentUser())
            .thenAnswer((_) async => testUser);

        // Event repository
        when(() => mockEventRepo.getActiveEvents())
            .thenAnswer((_) => Stream.value([]));
        when(() => mockEventRepo.getEventsAtVenue(any()))
            .thenAnswer((_) => Stream.value([]));

        // Collab repository (for badge counts)
        when(() => mockCollabRepo.getCollabsForUser(any()))
            .thenAnswer((_) => Stream.value([]));

        // ── 3. Pump the app ──────────────────────────────────────────────
        await pumpTestApp(tester);

        // ── 4. Navigate to venue detail screen ───────────────────────────
        // We cannot interact with map pins in testing, so push directly.
        unawaited(router.push('/discover/venue/place-1'));
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // Verify we're on the venue detail screen.
        expect(
          find.byKey(const ValueKey('venue_detail_screen')),
          findsOneWidget,
          reason: 'Venue detail screen should be visible',
        );

        // Verify venue name is displayed.
        expect(
          find.text('The Coffee Lab'),
          findsOneWidget,
          reason: 'Venue name should be displayed',
        );

        // ── 5. Tap check-in button ──────────────────────────────────────
        // The check-in button should show "Check in here" since we have no
        // active check-in and isWithinProximity is true.
        final checkInButton = find.byKey(const ValueKey('check_in_button'));
        expect(
          checkInButton,
          findsOneWidget,
          reason: 'Check-in button should be visible',
        );

        await tester.tap(checkInButton);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // ── 6. Verify people list shows after check-in ──────────────────
        // After check-in, the people list should show other users.
        // The other user "Alex" should be visible.
        expect(
          find.text('Alex'),
          findsOneWidget,
          reason:
              'Other checked-in user Alex should be visible in people list',
        );

        // ── 7. Tap wave button to send a wave ───────────────────────────
        final waveButton = find.byKey(
          const ValueKey('wave_button_other-user-1'),
        );
        expect(
          waveButton,
          findsOneWidget,
          reason: 'Wave button for the other user should be visible',
        );

        await tester.tap(waveButton);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // ── 8. Verify wave was sent ─────────────────────────────────────
        // The WaveActionCubit should show a success snackbar "Wave sent!".
        expect(
          find.text('Wave sent!'),
          findsOneWidget,
          reason: 'Wave sent confirmation should appear',
        );

        // Verify the wave repository sendWave was called.
        verify(
          () => mockWaveRepo.sendWave(
            fromUserId: 'test-user-1',
            toUserId: 'other-user-1',
            venueId: 'place-1',
            fromUserName: 'Tester',
            toUserName: 'Alex',
            venueName: 'The Coffee Lab',
            fromUserPhotoUrl: any(named: 'fromUserPhotoUrl'),
            toUserPhotoUrl: any(named: 'toUserPhotoUrl'),
          ),
        ).called(1);
      },
    );
  });
}
