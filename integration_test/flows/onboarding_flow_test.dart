import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:roam/app.dart';
import 'package:roam/features/onboarding/logic/onboarding_cubit.dart';
import 'package:roam/injection.dart';

import '../helpers/test_app.dart';

void main() {
  setUpAll(() async {
    await initTestEnvironment();

    // Register fallback values for mocktail matchers.
    registerFallbackValue(<String, dynamic>{});
    registerFallbackValue(File('/tmp/test_photo.jpg'));
  });

  group('Onboarding flow', () {
    testWidgets(
      'phone → OTP → name → vibes → permissions → discover',
      (tester) async {
        // ── 1. Start unauthenticated ──────────────────────────────────────
        await seedUnauthenticated();

        // Stub auth repository for the phone/OTP flow.
        when(() => mockAuthRepo.sendVerificationCode(any()))
            .thenAnswer((_) async => 'test-verification-id');
        when(
          () => mockAuthRepo.verifyOtp(
            verificationId: any(named: 'verificationId'),
            smsCode: any(named: 'smsCode'),
          ),
        ).thenAnswer(
          (_) async => testUser.copyWith(isOnboarded: false),
        );

        // Stubs for onboarding completion.
        when(() => mockAuthRepo.updateCurrentUser(any()))
            .thenAnswer((_) async => testUser);
        when(() => mockAuthRepo.getCurrentUser())
            .thenAnswer((_) async => testUser);
        when(() => mockAuthRepo.watchCurrentUser())
            .thenAnswer((_) => Stream.value(testUser));
        when(() => mockStorageService.uploadProfilePhoto(any(), any()))
            .thenAnswer((_) async => 'https://example.com/photo.jpg');

        await pumpTestApp(tester);

        // ── 2. Phone auth screen ──────────────────────────────────────────
        // Auth guard redirects unauthenticated users to /onboarding/phone.
        expect(
          find.byKey(const ValueKey('phone_input')),
          findsOneWidget,
          reason: 'Phone input should be visible on the phone auth screen',
        );

        // Enter a valid phone number (country code +1 is selected by default).
        await tester.enterText(
          find.byKey(const ValueKey('phone_input')),
          '5551234567',
        );
        await tester.pumpAndSettle();

        // Tap "Send code" button.
        await tester.tap(find.byKey(const ValueKey('onboarding_continue')));
        await tester.pumpAndSettle();

        // Verify sendVerificationCode was called.
        verify(() => mockAuthRepo.sendVerificationCode('+15551234567'))
            .called(1);

        // ── 3. OTP verification ───────────────────────────────────────────
        // After code sent, OTP input row should appear.
        expect(
          find.byKey(const ValueKey('otp_input')),
          findsOneWidget,
          reason: 'OTP input should appear after sending verification code',
        );

        // The OTP widget has 6 individual TextFields inside the otp_input Row.
        // Entering a multi-digit string in the first field triggers paste
        // handling which distributes digits and calls onCompleted.
        final otpFields = find.descendant(
          of: find.byKey(const ValueKey('otp_input')),
          matching: find.byType(TextField),
        );
        expect(otpFields, findsNWidgets(6));

        await tester.enterText(otpFields.first, '123456');
        await tester.pumpAndSettle();

        // Verify verifyOtp was called.
        verify(
          () => mockAuthRepo.verifyOtp(
            verificationId: 'test-verification-id',
            smsCode: '123456',
          ),
        ).called(1);

        // After OTP verification, the user is authenticated but not onboarded.
        // The auth guard redirects to /onboarding/profile.
        await tester.pumpAndSettle(const Duration(seconds: 1));

        // ── 4. Name & Photo screen ────────────────────────────────────────
        expect(
          find.byKey(const ValueKey('name_input')),
          findsOneWidget,
          reason: 'Name input should be visible on the profile screen',
        );

        // Enter a name.
        await tester.enterText(
          find.byKey(const ValueKey('name_input')),
          'Tester',
        );
        await tester.pumpAndSettle();

        // The "Next" button requires both name AND photo. Since we cannot
        // use a file picker in integration tests, we set the cubit state
        // programmatically and navigate to the next screen via GoRouter.
        getIt<OnboardingCubit>()
          ..setName('Tester')
          ..setPhoto(File('/tmp/test_photo.jpg'));

        // Navigate to vibes screen (simulating what NamePhotoScreen._onNext does).
        router.go('/onboarding/vibes');
        await tester.pumpAndSettle();

        // ── 5. Vibe selection screen ──────────────────────────────────────
        expect(
          find.byKey(const ValueKey('vibe_grid')),
          findsOneWidget,
          reason: 'Vibe grid should be visible on the vibes screen',
        );

        // Select 2 vibes (minimum required). VibeType.profileVibes includes
        // Coffee and Music as tappable VibeChip widgets.
        await tester.tap(find.text('Coffee'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Music'));
        await tester.pumpAndSettle();

        // Tap "Next" to proceed to permissions.
        await tester.tap(find.byKey(const ValueKey('onboarding_continue')));
        await tester.pumpAndSettle();

        // ── 6. Permissions screen ─────────────────────────────────────────
        expect(
          find.text('Almost there!'),
          findsOneWidget,
          reason: 'Permissions screen heading should be visible',
        );

        // In integration tests, permission_handler returns denied by default
        // on simulators. Use the cubit's debug helper to bypass.
        getIt<OnboardingCubit>().debugSetLocationGranted();

        // Tap "Start Roaming" to complete onboarding.
        await tester.tap(find.byKey(const ValueKey('onboarding_continue')));
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // ── 7. Verify arrival at discover screen ──────────────────────────
        // After completeOnboarding succeeds, auth guard redirects to /discover.
        // The discover screen contains a map view widget.
        expect(
          find.byKey(const ValueKey('map_view')),
          findsOneWidget,
          reason: 'Should arrive at the discover screen after onboarding',
        );

        // Verify the onboarding data was persisted correctly.
        verify(
          () => mockStorageService.uploadProfilePhoto(
            'test-user-1',
            any(),
          ),
        ).called(1);
        verify(() => mockAuthRepo.updateCurrentUser(any())).called(1);
      },
    );

    testWidgets(
      'debug sign-in bypasses phone auth and goes to profile',
      (tester) async {
        // ── Start unauthenticated ─────────────────────────────────────────
        await seedUnauthenticated();

        when(() => mockAuthRepo.debugSignIn()).thenAnswer(
          (_) async => testUser.copyWith(isOnboarded: false),
        );

        await pumpTestApp(tester);

        // Verify we start on the phone auth screen.
        expect(
          find.byKey(const ValueKey('phone_input')),
          findsOneWidget,
        );

        // Tap the debug auto-login button (visible in kDebugMode).
        await tester.tap(find.byKey(const ValueKey('debug_auto_login')));
        await tester.pumpAndSettle(const Duration(seconds: 1));

        // Verify debugSignIn was called.
        verify(() => mockAuthRepo.debugSignIn()).called(1);

        // After debug sign-in with isOnboarded: false, auth guard
        // redirects to /onboarding/profile.
        expect(
          find.byKey(const ValueKey('name_input')),
          findsOneWidget,
          reason: 'Debug sign-in should land on name/photo screen',
        );
      },
    );
  });
}
