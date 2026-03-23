import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:roam/app.dart';
import 'package:roam/features/collabs/data/models/collab_model.dart';
import 'package:roam/features/collabs/data/models/collab_proposal.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';
import 'package:roam/features/waves/data/models/wave_model.dart';

import '../helpers/test_app.dart';

void main() {
  final now = DateTime(2026);

  final mutualWave = WaveModel(
    id: 'wave-mutual-1',
    fromUserId: 'other-user-1',
    toUserId: 'test-user-1',
    venueId: 'venue-1',
    status: 'mutual',
    fromUserName: 'Alice',
    toUserName: 'Tester',
    venueName: 'Grounded Coffee',
    createdAt: now,
    expiresAt: now.add(const Duration(hours: 2)),
    mutualAt: now,
  );

  final collabFixture = CollabModel(
    id: 'collab-1',
    userIds: const ['test-user-1', 'other-user-1'],
    proposerId: 'test-user-1',
    waveId: 'wave-mutual-1',
    where: 'Grounded Coffee',
    when: 'Today at 3:00 PM',
    format: 'inPerson',
    status: 'pending',
    proposerName: 'Tester',
    recipientName: 'Alice',
    chatId: 'collab-1',
    createdAt: now,
    updatedAt: now,
  );

  setUpAll(() async {
    await initTestEnvironment();

    // Register fallback values for mocktail any() matchers on custom types.
    registerFallbackValue(
      const CollabProposal(
        toUserId: '',
        waveId: '',
        where: '',
        when: '',
        format: '',
      ),
    );
    registerFallbackValue(
      UserModel(
        uid: '',
        firstName: '',
        phoneNumber: '',
        createdAt: now,
        updatedAt: now,
      ),
    );
  });

  group('Collab + Chat flow', () {
    testWidgets(
      'waves tab → mutual wave card → collabs tab → plan collab → verify creation',
      (tester) async {
        // ── 1. Authenticate ───────────────────────────────────────────────
        await seedAuthenticated();

        // Stub wave repository streams.
        when(() => mockWaveRepo.getReceivedWavesStream(any()))
            .thenAnswer((_) => Stream.value(<WaveModel>[]));
        when(() => mockWaveRepo.getSentWavesStream(any()))
            .thenAnswer((_) => Stream.value(<WaveModel>[]));
        when(() => mockWaveRepo.getMutualWavesStream(any()))
            .thenAnswer((_) => Stream.value([mutualWave]));

        // Stub collab repository.
        when(() => mockCollabRepo.getCollabsForUser(any()))
            .thenAnswer((_) => Stream.value(<CollabModel>[]));
        when(
          () => mockCollabRepo.proposeCollab(
            proposal: any(named: 'proposal'),
            currentUser: any(named: 'currentUser'),
          ),
        ).thenAnswer((_) async => collabFixture);
        when(() => mockCollabRepo.getCollabById(any()))
            .thenAnswer((_) async => collabFixture);

        // Stub chat repository (needed if chat screen is reached).
        when(() => mockChatRepo.getMessages(any()))
            .thenAnswer((_) => Stream.value([]));
        when(() => mockChatRepo.getUnreadCount(any(), any()))
            .thenAnswer((_) => Stream.value(0));

        // Stub auth watch.
        when(() => mockAuthRepo.watchCurrentUser())
            .thenAnswer((_) => Stream.value(testUser));

        await pumpTestApp(tester);

        // ── 2. Navigate to Waves tab (index 1) ───────────────────────────
        final bottomNav = find.byKey(const ValueKey('bottom_nav'));
        expect(
          bottomNav,
          findsOneWidget,
          reason: 'Bottom navigation bar should be visible',
        );

        // Tap the Waves tab (index 1 — Activity icon).
        await tester.tap(
          find.descendant(
            of: bottomNav,
            matching: find.text('Waves'),
          ),
        );
        await tester.pumpAndSettle();

        // ── 3. Verify waves list screen is visible ────────────────────────
        expect(
          find.byKey(const ValueKey('waves_list_screen')),
          findsOneWidget,
          reason:
              'Waves list screen should be visible after tapping Waves tab',
        );

        // ── 4. Verify mutual wave card is displayed ───────────────────────
        await tester.pumpAndSettle(const Duration(seconds: 1));
        expect(
          find.byKey(const ValueKey('wave_card_wave-mutual-1')),
          findsOneWidget,
          reason: 'Mutual wave card for Alice should appear in the list',
        );

        // ── 5. Tap the mutual wave card ───────────────────────────────────
        await tester.tap(
          find.byKey(const ValueKey('wave_card_wave-mutual-1')),
        );
        await tester.pumpAndSettle();

        // The mutual wave screen should appear (auto-navigates to chat
        // after 2s, but we just verify it shows up).
        expect(
          find.byKey(const ValueKey('mutual_wave_screen')),
          findsOneWidget,
          reason: 'Mutual wave celebration screen should be displayed',
        );

        // ── 6. Go back and navigate to Collabs tab (index 2) ─────────────
        // Navigate back to waves list first.
        unawaited(router.push('/waves'));
        await tester.pumpAndSettle();

        // Tap the Collabs tab (index 2 — Users icon).
        await tester.tap(
          find.descendant(
            of: find.byKey(const ValueKey('bottom_nav')),
            matching: find.text('Collabs'),
          ),
        );
        await tester.pumpAndSettle();

        // ── 7. Verify collabs list screen ─────────────────────────────────
        expect(
          find.byKey(const ValueKey('collabs_list_screen')),
          findsOneWidget,
          reason: 'Collabs list screen should be visible',
        );

        // ── 8. Navigate to Plan Something screen via router ───────────────
        // Use the router directly since the Plan screen requires query params.
        unawaited(
          router.push(
            Uri(
              path: '/collabs/plan/wave-mutual-1',
              queryParameters: {
                'name': 'Alice',
                'venue': 'Grounded Coffee',
                'waveId': 'wave-mutual-1',
                'toUserId': 'other-user-1',
              },
            ).toString(),
          ),
        );
        await tester.pumpAndSettle();

        // ── 9. Verify Plan Something screen ───────────────────────────────
        expect(
          find.byKey(const ValueKey('plan_something_screen')),
          findsOneWidget,
          reason: 'Plan Something screen should be displayed',
        );

        // ── 10. Fill in Where field ───────────────────────────────────────
        // The venue name should already be pre-filled from query params.
        final whereField = find.byKey(const ValueKey('where_field'));
        expect(
          whereField,
          findsOneWidget,
          reason: 'Where field should be visible',
        );

        // Clear and enter a new location.
        await tester.enterText(whereField, 'Central Park Cafe');
        await tester.pumpAndSettle();

        // ── 11. Verify date and time pickers exist ────────────────────────
        expect(
          find.byKey(const ValueKey('date_picker')),
          findsOneWidget,
          reason: 'Date picker button should be visible',
        );
        expect(
          find.byKey(const ValueKey('time_picker')),
          findsOneWidget,
          reason: 'Time picker button should be visible',
        );

        // ── 12. Fill in optional note ─────────────────────────────────────
        final noteField = find.byKey(const ValueKey('note_field'));
        expect(
          noteField,
          findsOneWidget,
          reason: 'Note field should be visible',
        );
        await tester.enterText(noteField, 'Looking forward to it!');
        await tester.pumpAndSettle();

        // ── 13. Tap Send Plan CTA ─────────────────────────────────────────
        final sendPlanCta = find.byKey(const ValueKey('send_plan_cta'));
        expect(
          sendPlanCta,
          findsOneWidget,
          reason: 'Send Plan button should be visible',
        );

        await tester.tap(sendPlanCta);
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // ── 14. Verify proposeCollab was called ───────────────────────────
        verify(
          () => mockCollabRepo.proposeCollab(
            proposal: any(named: 'proposal'),
            currentUser: any(named: 'currentUser'),
          ),
        ).called(1);
      },
    );

    testWidgets(
      'collabs list shows collabs from stream',
      (tester) async {
        // ── 1. Authenticate ───────────────────────────────────────────────
        await seedAuthenticated();

        final activeCollab = CollabModel(
          id: 'collab-active-1',
          userIds: const ['test-user-1', 'other-user-1'],
          proposerId: 'other-user-1',
          waveId: 'wave-1',
          where: 'Central Park Cafe',
          when: 'Today at 3:00 PM',
          format: 'inPerson',
          status: 'confirmed',
          proposerName: 'Alice',
          recipientName: 'Tester',
          chatId: 'collab-active-1',
          createdAt: now,
          updatedAt: now,
          confirmedAt: now,
        );

        // Stub wave repository streams (needed for waves tab badge cubit).
        when(() => mockWaveRepo.getReceivedWavesStream(any()))
            .thenAnswer((_) => Stream.value(<WaveModel>[]));
        when(() => mockWaveRepo.getSentWavesStream(any()))
            .thenAnswer((_) => Stream.value(<WaveModel>[]));
        when(() => mockWaveRepo.getMutualWavesStream(any()))
            .thenAnswer((_) => Stream.value(<WaveModel>[]));

        // Stub collab repository with an active collab.
        when(() => mockCollabRepo.getCollabsForUser(any()))
            .thenAnswer((_) => Stream.value([activeCollab]));

        // Stub auth watch.
        when(() => mockAuthRepo.watchCurrentUser())
            .thenAnswer((_) => Stream.value(testUser));

        await pumpTestApp(tester);

        // ── 2. Navigate to Collabs tab ────────────────────────────────────
        await tester.tap(
          find.descendant(
            of: find.byKey(const ValueKey('bottom_nav')),
            matching: find.text('Collabs'),
          ),
        );
        await tester.pumpAndSettle(const Duration(seconds: 1));

        // ── 3. Verify collabs list screen shows the collab ────────────────
        expect(
          find.byKey(const ValueKey('collabs_list_screen')),
          findsOneWidget,
          reason: 'Collabs list screen should be visible',
        );

        // The collab card should show the partner name.
        expect(
          find.text('Alice'),
          findsOneWidget,
          reason: 'Alice collab card should appear in the list',
        );
      },
    );
  });
}
